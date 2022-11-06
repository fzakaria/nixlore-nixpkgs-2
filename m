From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: init at 221102-905925b4d
Date: Sun, 06 Nov 2022 18:47:30 +0000
Message-ID: <199674.rc1014875408@nixpkgs.nixlore.dev>
In-Reply-To: <199674.rc1014871220@nixpkgs.nixlore.dev>
References: <199674@nixpkgs.nixlore.dev> <199674.rc1014871220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199674#discussion_r1014875408
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -0,0 +1,86 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub, fetchzip, darktable, rawtherapee, ffmpeg, libheif, exiftool, nixosTests, makeWrapper }:
> +
> +let
> +  version = "221102-905925b4d";

I think that's just their versioning scheme. According to the phrasing in https://github.com/photoprism/photoprism/blob/7a295cab4931d15d685e272b9363c734cfe78c0f/README.md?plain=1#L47, those releases are considered stable. Should I contact the developer to make sure?
