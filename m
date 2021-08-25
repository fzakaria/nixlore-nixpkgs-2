From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python3Packages.versiontag: init at 1.2.0
Date: Wed, 25 Aug 2021 13:23:42 +0000
Message-ID: <135668.rc695747606@nixpkgs.nixlore.dev>
In-Reply-To: <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev> <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668#discussion_r695747606
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versiontag/default.nix b/pkgs/development/python-modules/versiontag/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  version = "1.2.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1q6mnmqdfapzd4vfr885a6i7v12ssq1akyd3d11wy2mgp9v24wzh";
> +  };
> +
> +  meta = with lib; {
> +    description = "Ultra-simple library design to make accessing the current version number of your software easy";

Opinionated change

```suggestion
    description = "Python library designed to make accessing the current version number of your software";
```
