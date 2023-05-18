From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-wavelan-plugin: init at 0.6.3
Date: Thu, 18 May 2023 13:44:33 +0000
Message-ID: <219639.rc1197848985@nixpkgs.nixlore.dev>
In-Reply-To: <219639.patch.084535bfb815@nixpkgs.nixlore.dev>
References: <219639@nixpkgs.nixlore.dev> <219639.patch.084535bfb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219639#discussion_r1197848985
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    url = "https://gitlab.xfce.org/panel-plugins/${pname}";
> +    rev-prefix = "${pname}-";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://docs.xfce.org/panel-plugins/xfce4-wavelan-plugin";
> +    description = "Display stats from a wireless LAN interface in the Xfce panel";
> +    license = licenses.gpl2Plus;

This is probably [not correct](https://gitlab.xfce.org/panel-plugins/xfce4-wavelan-plugin/-/blob/master/COPYING)?
