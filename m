From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdlauncher: init at 1.1.30
Date: Tue, 27 Jun 2023 21:30:22 +0000
Message-ID: <240023.rc1244382520@nixpkgs.nixlore.dev>
In-Reply-To: <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev> <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023#discussion_r1244382520
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
> @@ -0,0 +1,30 @@
> +{ pkgs, lib, ... }:

```suggestion
{ lib, fetchFromGitHub }:
```
this of course only works once you implemented the github wrapper currently it would have to be fetchurl. If you do it like that you don't need the `pkgs.` infront of it. The three dots aren't needed because the function only get's parameters it actually needs.
