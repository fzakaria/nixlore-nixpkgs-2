From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: support cross-compilation
Date: Tue, 11 Jan 2022 19:05:41 +0000
Message-ID: <151815.rc782447401@nixpkgs.nixlore.dev>
In-Reply-To: <151815.rc777147290@nixpkgs.nixlore.dev>
References: <151815@nixpkgs.nixlore.dev> <151815.rc777147290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151815#discussion_r782447401
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -2,6 +2,7 @@
>  , alsaSupport ? !stdenv.isDarwin, alsa-lib
>  , pulseSupport ? !stdenv.isDarwin, libpulseaudio
>  , CoreServices, AudioUnit, AudioToolbox
> +, glibc

Applied.
