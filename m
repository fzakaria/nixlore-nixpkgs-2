From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sget: init at unstable-2022-10-04
Date: Sat, 08 Oct 2022 17:59:06 +0000
Message-ID: <195057.rc990670565@nixpkgs.nixlore.dev>
In-Reply-To: <195057.rc990634885@nixpkgs.nixlore.dev>
References: <195057@nixpkgs.nixlore.dev> <195057.rc990634885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195057#discussion_r990670565
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sget/default.nix b/pkgs/tools/security/sget/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "sget";
> +  version = "unstable-08102022";

Yep it's better, thanks for the review!
