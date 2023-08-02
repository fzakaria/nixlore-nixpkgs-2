From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Wed, 02 Aug 2023 16:38:05 +0000
Message-ID: <246506.rc1282168699@nixpkgs.nixlore.dev>
In-Reply-To: <246506.patch.6826ce07fa4b@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev> <246506.patch.6826ce07fa4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#discussion_r1282168699
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10818,6 +10818,8 @@ with pkgs;
>  
>    netlify-cli = callPackage ../development/web/netlify-cli { };
>  
> +  nhost = callPackage ../development/web/nhost { };

Please try to add this at the right place. The letter `h` comes after the letter `e`.
