From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fedora-coreos-config-transpiler: init at 0.6.0
Date: Thu, 18 Jun 2020 20:59:30 +0000
Message-ID: <91057.rc442499270@nixpkgs.nixlore.dev>
In-Reply-To: <91057.patch.05c559cbc9b8@nixpkgs.nixlore.dev>
References: <91057@nixpkgs.nixlore.dev> <91057.patch.05c559cbc9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91057#discussion_r442499270
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, buildGoPackage }:
> +
> +with lib;
> +
> +buildGoPackage rec {

did you try using `buildGoModule` (with `vendorSha256`, as upstream ships a vendor folder)?
