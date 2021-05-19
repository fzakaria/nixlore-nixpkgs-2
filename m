From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: update distributions
Date: Wed, 19 May 2021 02:30:46 +0000
Message-ID: <123612.rc634871404@nixpkgs.nixlore.dev>
In-Reply-To: <123612.patch.eac381105715@nixpkgs.nixlore.dev>
References: <123612@nixpkgs.nixlore.dev> <123612.patch.eac381105715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123612#discussion_r634871404
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1168,7 +1195,7 @@ rec {
>      "passwd"
>    ];
>  
> -  commonDebianPackages = commonDebPackages ++ [ "sysvinit" "diff" "mktemp" ];
> +  commonDebianPackages = commonDebPackages ++ [ "sysvinit" "diff" ];

Can you add a note about the reason for the removal of this in the commit message?

Right now, I don't know why this was removed.
