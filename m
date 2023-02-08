From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Wed, 08 Feb 2023 16:19:06 +0000
Message-ID: <205299.rc1100375583@nixpkgs.nixlore.dev>
In-Reply-To: <205299.rc1090616340@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.rc1090616340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1100375583
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30323,7 +30323,7 @@ with pkgs;
>    };
>  
>    jabref = callPackage ../applications/office/jabref {
> -    jdk = javaPackages.compiler.openjdk18;
> +    jdk = jdk19;

Right, 5.9 was cut after https://github.com/JabRef/jabref/pull/9421 was merged.
