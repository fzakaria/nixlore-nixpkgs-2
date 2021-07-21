From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Wed, 21 Jul 2021 00:11:35 +0000
Message-ID: <130380.rc673572433@nixpkgs.nixlore.dev>
In-Reply-To: <130380.rc673088242@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.rc673088242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r673572433
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/3.36/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/3.36/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      patchShebangs $f
> +    done
> +  '';
> +
> +  postFixup = ''
> +    # So the polkit policy can reference /run/current-system/sw/bin/gnome-settings-daemon/gsd-backlight-helper
> +    mkdir -p $out/bin/gnome-settings-daemon
> +    ln -s $out/libexec/gsd-backlight-helper $out/bin/gnome-settings-daemon/gsd-backlight-helper

Done in 802f58327793d5138ef8efe110be9e1b62ba1571
