From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: init at 0.8.3
Date: Mon, 11 Sep 2023 01:59:01 +0000
Message-ID: <241587.rc1320921833@nixpkgs.nixlore.dev>
In-Reply-To: <241587.rc1320856762@nixpkgs.nixlore.dev>
References: <241587@nixpkgs.nixlore.dev> <241587.rc1320856762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241587#discussion_r1320921833
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/lutgen/default.nix b/pkgs/applications/graphics/lutgen/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lutgen-rs";

done
