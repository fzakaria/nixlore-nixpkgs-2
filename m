From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Add man and info outputs
Date: Sun, 06 Jun 2021 19:48:15 +0000
Message-ID: <125337.rc646178694@nixpkgs.nixlore.dev>
In-Reply-To: <125337.rc646047435@nixpkgs.nixlore.dev>
References: <125337@nixpkgs.nixlore.dev> <125337.rc646047435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125337#discussion_r646178694
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -8,6 +8,7 @@
>  , useOpenSSL ? !isBootstrap, openssl
>  , useNcurses ? false, ncurses
>  , withQt5 ? false, qtbase
> +, useSphinx ? (!isBootstrap && (useNcurses || withQt5)), sphinx, texinfo

Fair point, but I'll call the parameter `buildDocs`, because it builds man pages as well as info pages.
