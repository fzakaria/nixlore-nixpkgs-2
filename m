From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Sat, 16 Apr 2022 17:27:31 +0000
Message-ID: <168930.rc851652579@nixpkgs.nixlore.dev>
In-Reply-To: <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r851652579
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitea, bash, dialog, makeWrapper }:
> +
> +stdenv.mkDerivation rec {

Since you're not compiling anything you should use `stdenvNoCC`
