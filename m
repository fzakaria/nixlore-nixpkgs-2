From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: use `fetchgit`
Date: Sun, 01 Oct 2023 08:44:01 +0000
Message-ID: <258281.rc1342100823@nixpkgs.nixlore.dev>
In-Reply-To: <258281.patch.1231c76417b7@nixpkgs.nixlore.dev>
References: <258281@nixpkgs.nixlore.dev> <258281.patch.1231c76417b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258281#discussion_r1342100823
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -1,16 +1,17 @@
> [...]
>  
>    pname = "composer";
>    version = "2.6.4";
>  
> -  src = fetchFromGitHub {
> -    owner = "composer";
> -    repo = "composer";
> +  # Using `fetchgit` prevent the `composer.lock` file from being stripped out

s/prevent/prevents/g I think?

Also, not sure if I follow here. What exactly does that mean?
