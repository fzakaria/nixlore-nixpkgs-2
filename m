From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: add fonts.fontconfig.hinting.style option
Date: Sun, 26 Jun 2022 11:26:43 +0000
Message-ID: <179175.rc906799146@nixpkgs.nixlore.dev>
In-Reply-To: <179175.patch.659096dd89da@nixpkgs.nixlore.dev>
References: <179175@nixpkgs.nixlore.dev> <179175.patch.659096dd89da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179175#discussion_r906799146
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -226,7 +226,6 @@ in
>      (mkRenamedOptionModule [ "fonts" "fontconfig" "ultimate" "useEmbeddedBitmaps" ] [ "fonts" "fontconfig" "useEmbeddedBitmaps" ])
>      (mkRenamedOptionModule [ "fonts" "fontconfig" "ultimate" "forceAutohint" ] [ "fonts" "fontconfig" "forceAutohint" ])
>      (mkRenamedOptionModule [ "fonts" "fontconfig" "ultimate" "renderMonoTTFAsBitmap" ] [ "fonts" "fontconfig" "renderMonoTTFAsBitmap" ])
> -    (mkRemovedOptionModule [ "fonts" "fontconfig" "hinting" "style" ] "")

This seems to be removed a long time ago (2017? not sure since the GitHub blame interface is not helping here). I think maybe it is related to the changes when `fontconfig.ultimate` was removed, but not sure.
