From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: init at unstable-2023-09-28
Date: Fri, 29 Sep 2023 03:24:04 +0000
Message-ID: <257673.rc1340854816@nixpkgs.nixlore.dev>
In-Reply-To: <257673.rc1340589795@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev> <257673.rc1340589795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673#discussion_r1340854816
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {

Ahh yes, fixed it, thanks!
