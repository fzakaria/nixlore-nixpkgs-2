From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 02 Jul 2024 02:55:20 +0000
Message-ID: <209941.rc1661750667@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1661314264@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1661314264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1661750667
X-GitHub-Login: tobiasBora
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

Sorry, I missed your first message, you are right I can make itnon optional. I also realized (thanks oborg) that my new commit fails to compile flowblade, so wait before merging.
