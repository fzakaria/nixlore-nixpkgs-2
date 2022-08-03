From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika: init at 0.0.12
Date: Wed, 03 Aug 2022 16:48:47 +0000
Message-ID: <179763.rc936923782@nixpkgs.nixlore.dev>
In-Reply-To: <179763.rc916390884@nixpkgs.nixlore.dev>
References: <179763@nixpkgs.nixlore.dev> <179763.rc916390884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179763#discussion_r936923782
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4313,6 +4313,8 @@ with pkgs;
>  
>    piglit = callPackage ../tools/graphics/piglit { };
>  
> +  pika = callPackage ../tools/misc/pika { };

i am fine either way. but moved to `applications/graphics`
