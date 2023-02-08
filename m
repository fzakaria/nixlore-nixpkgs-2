From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 00:44:48 +0000
Message-ID: <215211.rc1099486965@nixpkgs.nixlore.dev>
In-Reply-To: <215211.patch.23a2446c564f@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.patch.23a2446c564f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099486965
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -40,37 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> -    pcre
> -    libepoxy
> -    at-spi2-core
> -    dbus
> +    pcre2
>      icu
>      libsignal-protocol-c
> -    librsvg

How did you determine which dependencies to remove? For example, [this was needed for the about window](https://github.com/NixOS/nixpkgs/commit/091b710c3f4f5138afcec281f1a21a203366820c), but wasn't obvious — it didn't fail the build or anything.
