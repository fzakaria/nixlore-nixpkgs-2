From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 15:40:39 +0000
Message-ID: <148257.rc761218037@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761123339@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761123339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761218037
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -113,6 +111,7 @@ stdenv.mkDerivation rec {
>      at-spi2-core
>      enchant2
>      libepoxy
> +    geoclue2

> Also it might mask passing `null` by accident.

how does it currently react when passing `null` into `buildInputs`? I was able to "nullify" some attributes of `nixpkgs` in an overlay, and haven't yet hit any assert (besides the one in `webkitgtk`), trace, warning, or such.
