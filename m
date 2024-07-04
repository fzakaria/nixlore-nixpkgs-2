From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 13:32:31 +0000
Message-ID: <209941.rc1665720277@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1665412328@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1665412328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665720277
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -43,7 +51,7 @@ mkKdeDerivation {
>      mlt
>      shared-mime-info
>      libv4l
> -  ];
> +  ] ++ lib.optional enableGlaxnimate glaxnimate;

sorry, my mistake, fixed in https://github.com/NixOS/nixpkgs/pull/324552
