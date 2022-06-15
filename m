From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 0.7.3 -> 0.8.0
Date: Wed, 15 Jun 2022 22:26:14 +0000
Message-ID: <171527.rc898489412@nixpkgs.nixlore.dev>
In-Reply-To: <171527.rc898016916@nixpkgs.nixlore.dev>
References: <171527@nixpkgs.nixlore.dev> <171527.rc898016916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171527#discussion_r898489412
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/haruna/default.nix b/pkgs/applications/video/haruna/default.nix
> @@ -6,69 +6,68 @@
> [...]
>      ffmpeg-full
> -    kcodecs
>      kconfig
>      kcoreaddons
>      kfilemetadata
>      ki18n
>      kiconthemes
>      kio

According to the GitLab page, they are only needed at build time.
https://invent.kde.org/multimedia/haruna/-/blob/master/README.md#dependencies
