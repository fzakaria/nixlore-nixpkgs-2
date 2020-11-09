From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciigraph: init at 0.5.1
Date: Mon, 09 Nov 2020 15:20:19 +0000
Message-ID: <103184.rc519892636@nixpkgs.nixlore.dev>
In-Reply-To: <103184.patch.a21867c0f874@nixpkgs.nixlore.dev>
References: <103184@nixpkgs.nixlore.dev> <103184.patch.a21867c0f874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103184#discussion_r519892636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/asciigraph/default.nix b/pkgs/tools/text/asciigraph/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Why not use buildGoModule and save the deps.nix?
