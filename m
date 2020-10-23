From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Fri, 23 Oct 2020 05:37:30 +0000
Message-ID: <99345.rc510619794@nixpkgs.nixlore.dev>
In-Reply-To: <99345.patch.0672de5b894a@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev> <99345.patch.0672de5b894a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#discussion_r510619794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -16,34 +15,28 @@
> [...]
> -  version = "1.16.2";
> +  version = "1.18.0";
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [
> +    "out"
> +    "dev"
> +    # "devdoc" # disabled until `hotdoc` is packaged in nixpkgs

```suggestion
    # "devdoc" # disabled until `hotdoc` is packaged in nixpkgs, see:
    # - https://github.com/NixOS/nixpkgs/pull/98767
    # - https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-702296551
```
