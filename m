From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciigraph: init at 0.5.1
Date: Tue, 10 Nov 2020 11:30:26 +0000
Message-ID: <103184.rc520492574@nixpkgs.nixlore.dev>
In-Reply-To: <103184.rc519892636@nixpkgs.nixlore.dev>
References: <103184@nixpkgs.nixlore.dev> <103184.rc519892636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103184#discussion_r520492574
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/asciigraph/default.nix b/pkgs/tools/text/asciigraph/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

The upstream is sadly not using `go.mod`.
