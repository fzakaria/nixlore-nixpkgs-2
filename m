From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwnck: make 3.36.0 default
Date: Thu, 24 Jun 2021 08:53:15 +0000
Message-ID: <127941.rc657758063@nixpkgs.nixlore.dev>
In-Reply-To: <127941.patch.8609f3fd20ed@nixpkgs.nixlore.dev>
References: <127941@nixpkgs.nixlore.dev> <127941.patch.8609f3fd20ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127941#discussion_r657758063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
> @@ -1,30 +1,76 @@
> [...]
> -    # ./xutils.h:31:10: fatal error: 'gdk/gdkx.h' file not found
> -    # #include <gdk/gdkx.h>
> -    broken = stdenv.isDarwin;
> +  meta = with lib; {
> +    description = "Library to manage X windows and workspaces (via pagers, tasklists, etc.)";
> +    license = licenses.lgpl21Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

Please add yourself as a maintainer.
