From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 21 Sep 2023 22:24:29 +0000
Message-ID: <253711.rc1333656487@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.7ec4ed7b6cc5@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.7ec4ed7b6cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1333656487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed-bzip2/default.nix b/pkgs/development/python-modules/indexed-bzip2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.5.0";
> +  format = "setuptools";
> +
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b4a7fda1d69d7d0650609cfffef598a5e07df59f152e0fa110fbdf1075e07673";

Could you update these hashes to the new format? e.g. `hash = "sha256-...";`
