From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: cleanup Adobe Flash Player
Date: Sun, 07 Feb 2021 22:22:42 +0000
Message-ID: <112335.rc571709452@nixpkgs.nixlore.dev>
In-Reply-To: <112335.patch.76dc1086dc3f@nixpkgs.nixlore.dev>
References: <112335@nixpkgs.nixlore.dev> <112335.patch.76dc1086dc3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112335#discussion_r571709452
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -47,28 +46,28 @@ let
> [...]
> -            "jre"
> +            "enableVLC"
>              "icedtea"
> -            "enableGoogleTalkPlugin"
> -            "enableFriBIDPlugin"
> -            "enableBluejeans"
> -            "enableAdobeReader"
> +            "jre"

I sorted this list when I added `enableAdobeFlash`, which is why this chunk of the diff is weird.
