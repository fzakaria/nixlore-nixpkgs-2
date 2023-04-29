From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: build from source
Date: Sat, 29 Apr 2023 17:16:29 +0000
Message-ID: <228907.rc1181104775@nixpkgs.nixlore.dev>
In-Reply-To: <228907.patch.8f1451462e15@nixpkgs.nixlore.dev>
References: <228907@nixpkgs.nixlore.dev> <228907.patch.8f1451462e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228907#discussion_r1181104775
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -1,104 +1,90 @@
> [...]
> -, libXdamage, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst
> -, libxcb, libuuid, libxshmfence, nspr, nss, pango, mesa
> -
> -, systemd
> +{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, makeDesktopItem
> +, copyDesktopItems, desktopToDarwinBundle, fixup_yarn_lock, makeWrapper, nodejs
> +, yarn
> +, electron

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, fetchYarnDeps
, makeDesktopItem
, copyDesktopItems
, desktopToDarwinBundle
, fixup_yarn_lock
, makeWrapper
, nodejs
, yarn
, electron
```

I suggest put each attribute in a single line here. It helps in future diffs.
