From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: init at 0.5.0
Date: Thu, 25 Nov 2021 19:52:10 +0000
Message-ID: <147297.rc757106011@nixpkgs.nixlore.dev>
In-Reply-To: <147297.rc756557479@nixpkgs.nixlore.dev>
References: <147297@nixpkgs.nixlore.dev> <147297.rc756557479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147297#discussion_r757106011
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchFromGitLab, pkg-config, wayland-scanner }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wlr-protocols";
> +  rev = "d998ee6fc64ea7e066014023653d1271b7702c09";

I'm doing the wlr-protocols stuff in a separate PR: I'll apply your comments there (https://github.com/NixOS/nixpkgs/pull/147296) and rebase this PR once everything is in.
