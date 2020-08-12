From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: 0.8.1 -> 0.9.5
Date: Wed, 12 Aug 2020 19:13:10 +0000
Message-ID: <95066.rc469482301@nixpkgs.nixlore.dev>
In-Reply-To: <95066.rc469166606@nixpkgs.nixlore.dev>
References: <95066@nixpkgs.nixlore.dev> <95066.rc469166606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95066#discussion_r469482301
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -22,16 +22,19 @@ with stdenv.lib;
> [...]
> +    sha256 = "14vbblf639f90bb4npg2xv53cpvk9am9ic4pmc1vnv4m3zsndjg5";
>    };
>  
> -  patches = [ ./patches/packages-osx.patch ./patches/undefined-macros.patch ];
> +  patches = [
> +    ./patches/packages-osx.patch
> +   # ./patches/undefined-macros.patch
> +  ];

Quite right. Sorry, I missed that by accident.
