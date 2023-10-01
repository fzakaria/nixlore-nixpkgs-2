From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: use `fetchgit`
Date: Sun, 01 Oct 2023 08:53:34 +0000
Message-ID: <258281.rc1342102051@nixpkgs.nixlore.dev>
In-Reply-To: <258281.rc1342100823@nixpkgs.nixlore.dev>
References: <258281@nixpkgs.nixlore.dev> <258281.rc1342100823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258281#discussion_r1342102051
X-GitHub-Login: drupol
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

I've updated the message, hope it's clearer now.

I also hope we can merge this PR quickly, if possible today.
