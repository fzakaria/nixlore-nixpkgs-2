From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 09:21:17 +0000
Message-ID: <209941.rc1665412328@nixpkgs.nixlore.dev>
In-Reply-To: <209941.patch.f54ae4edc760@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.patch.f54ae4edc760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665412328
X-GitHub-Login: K900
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

And this is still optional (again, why?)
