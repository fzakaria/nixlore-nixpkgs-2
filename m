From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wike: init at 1.5.6
Date: Fri, 10 Sep 2021 18:16:15 +0000
Message-ID: <137254.rc706380763@nixpkgs.nixlore.dev>
In-Reply-To: <137254.patch.7fad7281d86f@nixpkgs.nixlore.dev>
References: <137254@nixpkgs.nixlore.dev> <137254.patch.7fad7281d86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137254#discussion_r706380763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wike/default.nix b/pkgs/applications/misc/wike/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pkg-config
> +    ninja
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    appstream-glib
> +    desktop-file-utils

Should likely go to `nativeBuildInputs`. Same with `wrapGAppsHook` and `gobject-introspection`.
