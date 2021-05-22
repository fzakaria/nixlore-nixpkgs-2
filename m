From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Sat, 22 May 2021 02:43:05 +0000
Message-ID: <89084.rc637342797@nixpkgs.nixlore.dev>
In-Reply-To: <89084.rc431658739@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.rc431658739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r637342797
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchFromGitHub, requireFile, unzip, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  name = "airwindows-${version}";

I had some trouble pushing to this branch, so I made https://github.com/NixOS/nixpkgs/pull/123954
