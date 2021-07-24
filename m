From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hydrus: Update and improve package
Date: Sat, 24 Jul 2021 16:53:25 +0000
Message-ID: <131298.rc676021132@nixpkgs.nixlore.dev>
In-Reply-To: <131298.patch.4683bca7df8b@nixpkgs.nixlore.dev>
References: <131298@nixpkgs.nixlore.dev> <131298.patch.4683bca7df8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131298#discussion_r676021132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylzma/default.nix b/pkgs/development/python-modules/pylzma/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  # This vendors an old LZMA SDK
> +  # After some discussion, it seemed most reasonable to keep it that way
> +  # xz, and uefi-firmware-parser also does this
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "074anvhyjgsv2iby2ql1ixfvjgmhnvcwjbdz8gk70xzkzcm1fx5q";
> +  };
> +

checkInputs and pythonImportsCheck are missing.
