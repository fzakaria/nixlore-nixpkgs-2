From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kenlm: init at unstable-2020-11-14
Date: Mon, 23 Nov 2020 13:22:41 +0000
Message-ID: <103858.rc528698937@nixpkgs.nixlore.dev>
In-Reply-To: <103858.rc528680308@nixpkgs.nixlore.dev>
References: <103858@nixpkgs.nixlore.dev> <103858.rc528680308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103858#discussion_r528698937
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kenlm/default.nix b/pkgs/tools/text/kenlm/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, boost, eigen, xz, zlib, bzip2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kenlm-unstable";
> +  version = "2020-11-03";

@IvarWithoutBones suggested the opposite of this change and referred to #68518
