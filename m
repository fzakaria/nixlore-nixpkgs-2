From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-wavelan-plugin: init at 0.6.3
Date: Thu, 18 May 2023 13:23:43 +0000
Message-ID: <219639.rc1197821488@nixpkgs.nixlore.dev>
In-Reply-To: <219639.patch.084535bfb815@nixpkgs.nixlore.dev>
References: <219639@nixpkgs.nixlore.dev> <219639.patch.084535bfb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219639#discussion_r1197821488
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pkg-config
> +    intltool
> +  ];
> +
> +  buildInputs = [
> +    libxfce4ui
> +    xfce4-panel
> +    xfconf

Why is this needed?
