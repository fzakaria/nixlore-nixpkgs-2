From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopacked - init at 0.4.1
Date: Fri, 29 May 2020 22:40:09 +0000
Message-ID: <89177.rc432770049@nixpkgs.nixlore.dev>
In-Reply-To: <89177.patch.7c7fc820777a@nixpkgs.nixlore.dev>
References: <89177@nixpkgs.nixlore.dev> <89177.patch.7c7fc820777a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89177#discussion_r432770049
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopacked/default.nix b/pkgs/applications/misc/gopacked/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gopacked";
> +  version = "0.4.1";
> +  rev = "34820d249ca43d64e15c07108ea25db1fb522c1d";

This doesn't seem to be used anywhere
