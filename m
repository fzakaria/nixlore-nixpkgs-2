From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] witness: 0.1.1 -> 0.1.6
Date: Tue, 01 Mar 2022 09:13:13 +0000
Message-ID: <161824.rc816579595@nixpkgs.nixlore.dev>
In-Reply-To: <161824.patch.b17558d859b5@nixpkgs.nixlore.dev>
References: <161824@nixpkgs.nixlore.dev> <161824.patch.b17558d859b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161824#discussion_r816579595
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/witness/default.nix b/pkgs/tools/security/witness/default.nix
> @@ -1,25 +1,57 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
>  
>  buildGoModule rec {
>    pname = "witness";
> -  version = "0.1.1";
> +  version = "0.1.5";

This sholud be 0.1.6
