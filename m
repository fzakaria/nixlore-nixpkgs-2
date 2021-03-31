From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcat: init at 1.2.0
Date: Wed, 31 Mar 2021 13:14:51 +0000
Message-ID: <118142.rc604885909@nixpkgs.nixlore.dev>
In-Reply-To: <118142.patch.1f1981a74364@nixpkgs.nixlore.dev>
References: <118142@nixpkgs.nixlore.dev> <118142.patch.1f1981a74364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118142#discussion_r604885909
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xpath-expressions/default.nix b/pkgs/development/python-modules/xpath-expressions/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0yn2n733cffk2pa7m1g3bp2kq8v9fa6dh91rxssly2sbpng0bk83";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

`poetry-core`. If it does not work with only `poetry-core`, then upstream needs to fix their dependency.
