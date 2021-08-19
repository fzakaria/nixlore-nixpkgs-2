From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libreoffice: xdg-open-brief.patch not needed for 7.2
Date: Thu, 19 Aug 2021 11:27:37 +0000
Message-ID: <134776.rc692023839@nixpkgs.nixlore.dev>
In-Reply-To: <134776.rc692010172@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev> <134776.rc692010172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776#discussion_r692023839
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -63,8 +63,6 @@ in (mkDrv rec {
>      "-fno-visibility-inlines-hidden" # https://bugs.documentfoundation.org/show_bug.cgi?id=78174#c10
>    ];
>  
> -  patches = [ ./xdg-open-brief.patch ];

Ah, last Hydra build is still 7.1

But then should this be applied to fresh before updating?
