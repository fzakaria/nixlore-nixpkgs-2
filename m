From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: add support for Darwin builds
Date: Tue, 31 Aug 2021 14:21:22 +0000
Message-ID: <136287.rc699374156@nixpkgs.nixlore.dev>
In-Reply-To: <136287.rc699283205@nixpkgs.nixlore.dev>
References: <136287@nixpkgs.nixlore.dev> <136287.rc699283205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136287#discussion_r699374156
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -2,11 +2,16 @@
> [...]
>  , rustPlatform
>  , sqlite
> +, stdenv
> +, Security
> +, SystemConfiguration
>  }:
>  
> +with lib;

Valid point! I've removed it and rebased the PR on current master.
