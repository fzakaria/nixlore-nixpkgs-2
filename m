From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvacious: 0.14 -> 0.15
Date: Thu, 21 Oct 2021 00:25:31 +0000
Message-ID: <139795.rc733235177@nixpkgs.nixlore.dev>
In-Reply-To: <139795.rc729670342@nixpkgs.nixlore.dev>
References: <139795@nixpkgs.nixlore.dev> <139795.rc729670342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139795#discussion_r733235177
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -1,32 +1,42 @@
> -{ lib, stdenvNoCC, fetchFromGitHub, curl, xclip }:
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, curl
> +, wl-clipboard
> +, xclip

Is setting `buildInputs` necessary for anything? The dependencies are properly identified just by path scanning.
