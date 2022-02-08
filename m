From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Tue, 08 Feb 2022 18:01:19 +0000
Message-ID: <158098.rc801915939@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800106136@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800106136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r801915939
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-parallel-lint/default.nix b/pkgs/development/php-packages/php-parallel-lint/default.nix
> @@ -1,40 +1,31 @@
> [...]
> -  ];
> +  dontUnpack = true;
>  
> -  buildPhase = ''
> -    composer dump-autoload
> -    box build
> -  '';
> +  nativeBuildInputs = [ makeWrapper ];

Thanks for taking the time to carefully explain each points.

I still do not agree with some of them, but I'm here to learn and I accept our disagreement.
The goal here is to move forward anyway :)

I did the changes you suggest and I hope it's ok now.
