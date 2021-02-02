From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbstluftwm: Add option to specify package
Date: Tue, 02 Feb 2021 08:55:34 +0000
Message-ID: <111312.rc568425425@nixpkgs.nixlore.dev>
In-Reply-To: <111312.rc567353133@nixpkgs.nixlore.dev>
References: <111312@nixpkgs.nixlore.dev> <111312.rc567353133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111312#discussion_r568425425
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
> @@ -11,6 +11,16 @@ in
>      services.xserver.windowManager.herbstluftwm = {
>        enable = mkEnableOption "herbstluftwm";
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.herbstluftwm;
> +        defaultText = "pkgs.herbstluftwm";
> +        example = literalExample "pkgs.herbstluftwm";

I looked at syncthing for reference:
https://search.nixos.org/options?channel=20.09&show=services.syncthing.package&from=0&size=50&sort=relevance&query=syncthing
