From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espup: init at 0.4.1
Date: Mon, 31 Jul 2023 09:47:04 +0000
Message-ID: <246087.rc1279058929@nixpkgs.nixlore.dev>
In-Reply-To: <246087.rc1278617908@nixpkgs.nixlore.dev>
References: <246087@nixpkgs.nixlore.dev> <246087.rc1278617908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246087#discussion_r1279058929
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41544,4 +41544,5 @@ with pkgs;
>  
>    wttrbar = callPackage ../applications/misc/wttrbar { };
>  
> +  espup = callPackage ../development/tools/espup { };

Sorry, I didn't see categories prefixed with `###`. Fixed.
