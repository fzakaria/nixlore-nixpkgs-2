From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Mon, 30 Jan 2023 13:18:36 +0000
Message-ID: <205299.rc1090616340@nixpkgs.nixlore.dev>
In-Reply-To: <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1090616340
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

5.9 was targeted at JDK17 - whatever comes next will use JDK19
