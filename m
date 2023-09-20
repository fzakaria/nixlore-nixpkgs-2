From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydateinfer: init at 0.3.0
Date: Wed, 20 Sep 2023 11:20:17 +0000
Message-ID: <255506.rc1331481126@nixpkgs.nixlore.dev>
In-Reply-To: <255506.patch.9ed019d23558@nixpkgs.nixlore.dev>
References: <255506@nixpkgs.nixlore.dev> <255506.patch.9ed019d23558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255506#discussion_r1331481126
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydateinfer/default.nix b/pkgs/development/python-modules/pydateinfer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "pydateinfer";
> +  version = "0.3.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "wdm0006";
> +    repo = "dateinfer";
> +    rev = "0.3.0,"; # yes the comma is required, this is correct name of git tag

```suggestion
    rev = "${version},"; # yes the comma is required, this is correct name of git tag
```
