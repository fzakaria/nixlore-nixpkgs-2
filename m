From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Fri, 05 Jun 2020 19:58:30 +0000
Message-ID: <89084.rc436136928@nixpkgs.nixlore.dev>
In-Reply-To: <89084.rc431658739@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.rc431658739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r436136928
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

@OPNA2608 I seem to have messed up the push, sorry.
I'm working on getting the new fork to build, and once will than push the fixes.
