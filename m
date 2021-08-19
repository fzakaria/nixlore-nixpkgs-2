From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libreoffice: xdg-open-brief.patch not needed for 7.2
Date: Thu, 19 Aug 2021 15:25:22 +0000
Message-ID: <134776.rc692225491@nixpkgs.nixlore.dev>
In-Reply-To: <134776.rc692010172@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev> <134776.rc692010172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776#discussion_r692225491
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -63,8 +63,6 @@ in (mkDrv rec {
>      "-fno-visibility-inlines-hidden" # https://bugs.documentfoundation.org/show_bug.cgi?id=78174#c10
>    ];
>  
> -  patches = [ ./xdg-open-brief.patch ];

I guess this could be applied just before switching fresh to 7.2.0.
