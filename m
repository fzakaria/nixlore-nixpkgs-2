From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godu: init at 1.3.0
Date: Tue, 25 Aug 2020 15:06:20 +0000
Message-ID: <96282.rc476522287@nixpkgs.nixlore.dev>
In-Reply-To: <96282.patch.128e0ec04b84@nixpkgs.nixlore.dev>
References: <96282@nixpkgs.nixlore.dev> <96282.patch.128e0ec04b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96282#discussion_r476522287
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/godu/default.nix b/pkgs/tools/misc/godu/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Upstream ship `go.mod`, so it `buildGoModule` is preferred here.
