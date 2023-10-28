From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circumflex: 3.2 -> 3.5
Date: Sat, 28 Oct 2023 09:24:20 +0000
Message-ID: <258656.rc1375218420@nixpkgs.nixlore.dev>
In-Reply-To: <258656.patch.1f8c0e34995f@nixpkgs.nixlore.dev>
References: <258656@nixpkgs.nixlore.dev> <258656.patch.1f8c0e34995f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258656#discussion_r1375218420
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, less, ncurses, buildGoModule, fetchFromGitHub, makeWrapper }:
> +{ lib, less, ncurses, buildGo121Module, fetchFromGitHub, makeWrapper }:
>  
> -buildGoModule rec {
> +buildGo121Module rec {

This should be the default now.
