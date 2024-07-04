From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 13:51:53 +0000
Message-ID: <209941.rc1665745087@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1665410158@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1665410158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665745087
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
> @@ -80,15 +81,19 @@ mkDerivation {
>      kpurpose
>      kdeclarative
>      wrapGAppsHook3
> +    glaxnimate
>    ];
>    # Both MLT and FFMpeg paths must be set or Kdenlive will complain that it

Yes, but you changed what the patch does, so the comment needs updating as well.
