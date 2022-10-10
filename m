From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 10 Oct 2022 19:16:45 +0000
Message-ID: <186857.rc991578699@nixpkgs.nixlore.dev>
In-Reply-To: <186857@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#discussion_r991578699
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -192,6 +192,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `aws` package has been removed due to being abandoned by the upstream. It is recommended to use `awscli` or `awscli2` instead.
>  
> +- The `xdg.portal.gtkUsePortal` option has been removed due to deprecation. Consider not setting the variable or set `GTK_USE_PORTAL`  yourself via `environment.sessionVariables`.

The option has only been deprecated this summer. It should probably not be removed until stable users see its deprecation. Also it is important to highlight that the option was problematic (e.g. it could make boot several minutes slower).
