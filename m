From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sat, 25 Jun 2022 16:50:52 +0000
Message-ID: <179019.rc906702989@nixpkgs.nixlore.dev>
In-Reply-To: <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev> <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#discussion_r906702989
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6903,6 +6903,8 @@ with pkgs;
>  
>    httplab = callPackage ../tools/networking/httplab { };
>  
> +  hashlink = callPackage ../development/interpreters/hashlink { };

`hashlink` is not at alphabetically ordered.
Also add it to the correct section ( `development/interpreters`)
