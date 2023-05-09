From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: adjust fontconfig on macOS
Date: Tue, 09 May 2023 20:26:23 +0000
Message-ID: <229456.rc1189099093@nixpkgs.nixlore.dev>
In-Reply-To: <229456.rc1186428425@nixpkgs.nixlore.dev>
References: <229456@nixpkgs.nixlore.dev> <229456.rc1186428425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229456#discussion_r1189099093
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -62,4 +63,8 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ marcweber yurrriq ];
>      platforms = platforms.all;
>    };
> +
> +  FONTCONFIG_FILE = lib.optional stdenv.isDarwin (makeFontsConf {

I can't seem to find any reference to that, but I'm known to miss the obvious sometimes. Could you share a link?
