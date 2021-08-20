From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcolor: unstable -> 0.5.0
Date: Fri, 20 Aug 2021 10:27:08 +0000
Message-ID: <134937.rc692841374@nixpkgs.nixlore.dev>
In-Reply-To: <134937.patch.803790c1a665@nixpkgs.nixlore.dev>
References: <134937@nixpkgs.nixlore.dev> <134937.patch.803790c1a665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134937#discussion_r692841374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcolor/default.nix b/pkgs/tools/graphics/xcolor/default.nix
> @@ -1,30 +1,47 @@
> [...]
> -rustPlatform.buildRustPackage rec {
> +let
> +  desktopItem = makeDesktopItem {
> +    name = "XColor";
> +    exec = "xcolor -s";
> +    desktopName = "XColor";
> +    comment =
> +      "Select colors visible anywhere on the screen to get their RGB representation";

```suggestion
    comment = "Select colors visible anywhere on the screen to get their RGB representation";
```
