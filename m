From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: init module
Date: Mon, 07 Feb 2022 02:36:13 +0000
Message-ID: <158321.rc800281231@nixpkgs.nixlore.dev>
In-Reply-To: <158321.rc800223091@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev> <158321.rc800223091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321#discussion_r800281231
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
> @@ -0,0 +1,45 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [ starcraft66 ];
> +
> +  options = {
> +    services.pipewire.easyeffects = {
> +      enable = lib.mkEnableOption "Audio effects for PipeWire applications.";
> +
> +      package = lib.mkOption {

I can remove this option, I just left it there because I referred to other pipewire modules to write this one.
