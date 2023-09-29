From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Fri, 29 Sep 2023 12:12:58 +0000
Message-ID: <218590.rc1341292622@nixpkgs.nixlore.dev>
In-Reply-To: <218590.rc1340721487@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev> <218590.rc1340721487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#discussion_r1341292622
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37597,6 +37597,8 @@ with pkgs;
>    foomatic-db-ppds = callPackage ../misc/cups/drivers/foomatic-db-ppds {};
>    foomatic-db-ppds-withNonfreeDb = callPackage ../misc/cups/drivers/foomatic-db-ppds { withNonfreeDb = true; };
>  
> +  game-rs = callPackage ../misc/game-rs { };

is it possible to keep it here and i move it to by-name when i update the package? rebasing over so many commits is causing issues or i could open another PR and move the changes to a new branch which is based on a newer commit with by-name folder
