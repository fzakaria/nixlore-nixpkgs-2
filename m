From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] override ap-normalize version with 0.1.0.1
Date: Thu, 22 Jul 2021 01:07:51 +0000
Message-ID: <130946.rc674439394@nixpkgs.nixlore.dev>
In-Reply-To: <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev> <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946#discussion_r674439394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
> @@ -0,0 +1,17 @@
> +{ mkDerivation, base, fetchgit, inspection-testing, lib
> +, transformers
> +}:
> +mkDerivation {
> +  pname = "ap-normalize";
> +  version = "0.1.0.1";
> +  src = fetchgit {

Lets use fetchFromGitLab.
