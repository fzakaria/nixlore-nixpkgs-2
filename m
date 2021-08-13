From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sx: init
Date: Fri, 13 Aug 2021 11:56:45 +0000
Message-ID: <133438.rc688457501@nixpkgs.nixlore.dev>
In-Reply-To: <133438.rc688339940@nixpkgs.nixlore.dev>
References: <133438@nixpkgs.nixlore.dev> <133438.rc688339940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133438#discussion_r688457501
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sx.nix b/nixos/modules/services/x11/display-managers/sx.nix
> @@ -0,0 +1,39 @@
> [...]
> +in {
> +  options = {
> +    services.xserver.displayManager.sx = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable the "sx" pseudo-display manager, which allows users

`mkEnableOption` specifies a short description, not sure if thats the right thing to do here
