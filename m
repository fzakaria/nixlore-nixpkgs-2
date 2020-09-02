From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Wed, 02 Sep 2020 12:16:56 +0000
Message-ID: <96697.rc482022570@nixpkgs.nixlore.dev>
In-Reply-To: <96697.rc482006247@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.rc482006247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r482022570
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xwayland.nix b/nixos/modules/services/x11/xwayland.nix
> @@ -0,0 +1,45 @@
> [...]
> +{
> +  options.programs.xwayland = {
> +
> +    enable = mkEnableOption ''
> +      Xwayland X server allows running X programs on a Wayland compositor.
> +    '';
> +
> +    globalFontPath = mkOption {

Done and renamed to `defaultFontPath`
