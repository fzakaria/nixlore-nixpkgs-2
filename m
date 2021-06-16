From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal-wlr: 0.3.0 -> 0.4.0 and module
Date: Wed, 16 Jun 2021 16:49:19 +0000
Message-ID: <127085.rc652869810@nixpkgs.nixlore.dev>
In-Reply-To: <127085.patch.f4dd218c7c75@nixpkgs.nixlore.dev>
References: <127085@nixpkgs.nixlore.dev> <127085.patch.f4dd218c7c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127085#discussion_r652869810
X-GitHub-Login: jtojnar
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

The variable should probably be escaped.
