From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.c2hsc: apply patchto find gcc
Date: Fri, 05 Jun 2020 23:05:19 +0000
Message-ID: <89488.rc436200755@nixpkgs.nixlore.dev>
In-Reply-To: <89488.rc435636358@nixpkgs.nixlore.dev>
References: <89488@nixpkgs.nixlore.dev> <89488.rc435636358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89488#discussion_r436200755
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -26,6 +26,12 @@ self: super: {
>    # successfully with recent versions of the compiler).
>    bin-package-db = null;
>  
> +  # release is taking long

https://github.com/jwiegley/c2hsc/issues/41
