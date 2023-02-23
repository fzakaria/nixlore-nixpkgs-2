From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Thu, 23 Feb 2023 03:06:29 +0000
Message-ID: <217402.rc1115197993@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1115147644@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1115147644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1115197993
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xborders/default.nix b/pkgs/tools/X11/xborders/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  libwnck,
> +  gtk3,
> +  libnotify,
> +  wrapGAppsHook,
> +  gobject-introspection
> +}:

Oh I didn't know that was a thing! I'll use it in future, thanks.
