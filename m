From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: init at 10.0.11
Date: Sun, 19 Feb 2023 20:54:26 +0000
Message-ID: <217207.rc1111320179@nixpkgs.nixlore.dev>
In-Reply-To: <217207.r1304873923@nixpkgs.nixlore.dev>
References: <217207@nixpkgs.nixlore.dev> <217207.r1304873923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217207#discussion_r1111320179
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -199,6 +199,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>      phpstan = callPackage ../development/php-packages/phpstan { };
>  
> +    phpunit = callPackage ../development/php-packages/phpunit { };

This should not be in `pkgs/top-level/php-packages.nix` . You should consider `phpunit` just like an arbitrary binary.
