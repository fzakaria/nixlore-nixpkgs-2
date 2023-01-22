From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sfnt2woff: fix build
Date: Sun, 22 Jan 2023 00:06:50 +0000
Message-ID: <211966.rc1083370426@nixpkgs.nixlore.dev>
In-Reply-To: <211966.patch.9cdb6d99a703@nixpkgs.nixlore.dev>
References: <211966@nixpkgs.nixlore.dev> <211966.patch.9cdb6d99a703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211966#discussion_r1083370426
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2328,4 +2328,7 @@ self: super: {
>    # posix-api has had broken tests since 2020 (until at least 2023-01-11)
>    # raehik has a fix pending: https://github.com/andrewthad/posix-api/pull/14
>    posix-api = dontCheck super.posix-api;
> +
> +  # multiple bounds too strict

Upstream issue should be linked in this comment anyways.
