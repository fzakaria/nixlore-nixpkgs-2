From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Wed, 21 Jul 2021 00:08:34 +0000
Message-ID: <130380.rc673571180@nixpkgs.nixlore.dev>
In-Reply-To: <130380.rc673088098@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.rc673088098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r673571180
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/3.36/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/3.36/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +    updateScript = gnome.updateScript {
> +      packageName = repoName;
> +      attrPath = "gnome.${pname}";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    license = licenses.gpl2Plus;

Done in 802f58327793d5138ef8efe110be9e1b62ba1571
