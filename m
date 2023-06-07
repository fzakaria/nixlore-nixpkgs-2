From: "jakub-pravda" <jakub-pravda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] questdb: init at 7.1.3
Date: Wed, 07 Jun 2023 10:19:08 +0000
Message-ID: <234069.rc1221333138@nixpkgs.nixlore.dev>
In-Reply-To: <234069.rc1219512980@nixpkgs.nixlore.dev>
References: <234069@nixpkgs.nixlore.dev> <234069.rc1219512980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234069#discussion_r1221333138
X-GitHub-Login: jakub-pravda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40630,4 +40630,6 @@ with pkgs;
>    isolate = callPackage ../tools/security/isolate { };
>  
>    reindeer = callPackage ../development/tools/reindeer { };
> +
> +  questdb = callPackage ../servers/nosql/questdb { };

I have moved it, hopefully to the right place (but not sure, the file is pretty large and little bit messy)
