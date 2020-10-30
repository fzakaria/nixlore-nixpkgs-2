From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versus: init at 1.0
Date: Fri, 30 Oct 2020 14:42:23 +0000
Message-ID: <102147.rc515147383@nixpkgs.nixlore.dev>
In-Reply-To: <102147.rc515082366@nixpkgs.nixlore.dev>
References: <102147@nixpkgs.nixlore.dev> <102147.rc515082366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102147#discussion_r515147383
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/versus/default.nix b/pkgs/applications/networking/versus/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Oh, it is! Rebased.
