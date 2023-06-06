From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] questdb: init at 7.1.3
Date: Tue, 06 Jun 2023 12:03:19 +0000
Message-ID: <234069.rc1219512980@nixpkgs.nixlore.dev>
In-Reply-To: <234069.patch.0cddbe54736b@nixpkgs.nixlore.dev>
References: <234069@nixpkgs.nixlore.dev> <234069.patch.0cddbe54736b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234069#discussion_r1219512980
X-GitHub-Login: SuperSandro2000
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

Please sort this into a fitting category and sort there alphabetically.
