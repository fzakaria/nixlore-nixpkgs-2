From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 19 Jul 2023 06:35:03 +0000
Message-ID: <240329.rc1267601151@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.3fae5c931ee9@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.3fae5c931ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1267601151
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anchor-kr/default.nix b/pkgs/development/python-modules/anchor-kr/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPythonPackage, fetchFromGitHub, lib }:
> +buildPythonPackage rec {
> +  pname = "anchor";
> +  version = "3";
> +  src = fetchFromGitHub {

same as anitopy
