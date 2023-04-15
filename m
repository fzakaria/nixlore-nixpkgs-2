From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pet: add ldflags to set version of application
Date: Sat, 15 Apr 2023 07:11:18 +0000
Message-ID: <226153.rc1167413350@nixpkgs.nixlore.dev>
In-Reply-To: <226153.rc1167253462@nixpkgs.nixlore.dev>
References: <226153@nixpkgs.nixlore.dev> <226153.rc1167253462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226153#discussion_r1167413350
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pet/default.nix b/pkgs/development/tools/pet/default.nix
> @@ -13,6 +13,10 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-dUvp7FEW09V0xMuhewPGw3TuAic/sD7xyXEYviZ2Ivs=";
>  
> +  ldflags = [
> +    "-s -w -X github.com/knqyf263/pet/cmd.version=${version}"

Thank you!
