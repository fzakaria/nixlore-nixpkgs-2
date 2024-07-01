From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Mon, 01 Jul 2024 16:50:26 +0000
Message-ID: <209941.rc1661314264@nixpkgs.nixlore.dev>
In-Reply-To: <209941.patch.f54ae4edc760@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.patch.f54ae4edc760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1661314264
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -12,6 +13,8 @@
>    libv4l,
>    frei0r,
>    fetchpatch,
> +  glaxnimate,
> +  enableGlaxnimate ? true,

Again, does this really need to be conditional?
