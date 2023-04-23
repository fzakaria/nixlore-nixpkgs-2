From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: tweak update script; winePackages.stable: 8.0 -> 8.0.1, winePackages.{unstable,staging}: 8.5 -> 8.7
Date: Sun, 23 Apr 2023 21:38:58 +0000
Message-ID: <227785.rc1174656727@nixpkgs.nixlore.dev>
In-Reply-To: <227785.rc1174656424@nixpkgs.nixlore.dev>
References: <227785@nixpkgs.nixlore.dev> <227785.rc1174656424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227785#discussion_r1174656727
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -105,10 +117,13 @@ in rec {
>    staging = fetchFromGitHub rec {
>      # https://github.com/wine-staging/wine-staging/releases
>      inherit (unstable) version;

Yeah... I'm not too happy about it either way. Originally I just wanted to update stable because that is the only wine I use myself at the moment, so I'm also happy to strip the 8.6 update entirely and wait for 8.7.
