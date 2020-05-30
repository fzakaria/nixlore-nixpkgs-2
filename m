From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add bitbox02
Date: Sat, 30 May 2020 12:49:18 +0000
Message-ID: <89119.rc432839116@nixpkgs.nixlore.dev>
In-Reply-To: <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev> <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119#discussion_r432839116
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitbox02/default.nix b/pkgs/development/python-modules/bitbox02/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1mcbg7bvlsii1kj2mm5686z01pwcc36qbqlhz4a8syjrzjm6pl2k";
> +  };
> +
> +  doCheck = false;

Please add a comment why you skip tests or fix the tests, so they don't need to be skipped.
