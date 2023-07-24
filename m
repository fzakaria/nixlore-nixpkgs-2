From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Mon, 24 Jul 2023 13:38:36 +0000
Message-ID: <244326.rc1272278508@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1271554484@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1271554484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1272278508
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/gtk-docs.nix b/pkgs/applications/misc/rtfm/gtk-docs.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  pango_version = "1.50.14";
> +  pango_docs = fetchFromGitHub {
> +    owner = "GNOME";
> +    repo = "pango";
> +    rev = "refs/tags/${finalAttrs.pango_version}";
> +    hash = "sha256-b3N9kM8xZ/FkpPR9gYJz96tiG/XUOUB6ipfLmBllCKc=";
> +  };

I didn't find docs in gtk/pango/libadwaita nix packages.
