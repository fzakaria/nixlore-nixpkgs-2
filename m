From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Thu, 17 Dec 2020 12:27:25 +0000
Message-ID: <106454.rc545051779@nixpkgs.nixlore.dev>
In-Reply-To: <106454.r554556844@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.r554556844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r545051779
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/generic.nix b/pkgs/applications/networking/cluster/nomad/generic.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub, version, sha256 }:
> +{ stdenv , buildGoPackage , fetchFromGitHub , version , sha256 }:

nit: revert this bc no other changes
