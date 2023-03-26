From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Sun, 26 Mar 2023 04:34:38 +0000
Message-ID: <223117.rc1148474196@nixpkgs.nixlore.dev>
In-Reply-To: <223117.rc1148432310@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.rc1148432310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1148474196
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -1,72 +1,64 @@
> [...]
> +    FAV=$out/data/flutter_assets/assets/favicon.png
>      ICO=$out/share/icons
>  
>      install -D $FAV $ICO/fluffychat.png
>      mkdir $out/share/applications
>      cp $desktopItem/share/applications/*.desktop $out/share/applications
> -
>      for s in 24 32 42 64 128 256 512; do

I do not think so. It was this way before, in the original package.

Will check.
