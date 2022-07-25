From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencolorio: 2.0.2 -> 2.1.2
Date: Mon, 25 Jul 2022 13:09:49 +0000
Message-ID: <182695.rc928865714@nixpkgs.nixlore.dev>
In-Reply-To: <182695.patch.a91286dd664b@nixpkgs.nixlore.dev>
References: <182695@nixpkgs.nixlore.dev> <182695.patch.a91286dd664b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182695#discussion_r928865714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,40 +1,55 @@
> [...]
> +# Python bindings
> +, pythonBindings ? true # Python bindings
> +, python3Packages
> +# Build apps
> +, buildApps ? true # Utility applications
> +, lcms2
> +, openimageio2
> +, openexr }:

```suggestion
, openexr
}:
```
