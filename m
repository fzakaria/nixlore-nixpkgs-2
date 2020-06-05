From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.c2hsc: apply patchto find gcc
Date: Fri, 05 Jun 2020 01:03:48 +0000
Message-ID: <89488.rc435636358@nixpkgs.nixlore.dev>
In-Reply-To: <89488.r424932628@nixpkgs.nixlore.dev>
References: <89488@nixpkgs.nixlore.dev> <89488.r424932628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89488#discussion_r435636358
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -26,6 +26,12 @@ self: super: {
>    # successfully with recent versions of the compiler).
>    bin-package-db = null;
>  
> +  # release is taking long

Could you create an issue upstream asking for a release (or link to an issue if it already exists), and then put that issue here in a comment.

This is so that we know when this override can be removed.
