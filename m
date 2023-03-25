From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Sat, 25 Mar 2023 21:02:11 +0000
Message-ID: <223117.rc1148432310@nixpkgs.nixlore.dev>
In-Reply-To: <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1148432310
X-GitHub-Login: lucasew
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

Isn't there any function or hook that does this conversion automatically?
