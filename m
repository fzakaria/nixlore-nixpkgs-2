From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal-wlr: 0.3.0 -> 0.4.0 and module
Date: Thu, 17 Jun 2021 08:34:29 +0000
Message-ID: <127085.rc653349534@nixpkgs.nixlore.dev>
In-Reply-To: <127085.rc652869810@nixpkgs.nixlore.dev>
References: <127085@nixpkgs.nixlore.dev> <127085.rc652869810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127085#discussion_r653349534
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/wlr.nix b/nixos/modules/config/xdg/portals/wlr.nix
> @@ -0,0 +1,69 @@
> [...]
> +        {
> +          screencast = {
> +            output_name = "HDMI-A-1";
> +            max_fps = 30;
> +            exec_before = "disable_notifications.sh";
> +            exec_after = "enable_notifications.sh";
> +            chooser_type = "simple";
> +            chooser_cmd = "${pkgs.slurp}/bin/slurp -f %o -or";

I actually escaped it before, but for some reason when unescaped it shows up properly in the manpage and manual. I'm not sure why...
