From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] damon: init at unstable-2021-10-12
Date: Tue, 12 Oct 2021 18:41:39 +0000
Message-ID: <141384.rc727399643@nixpkgs.nixlore.dev>
In-Reply-To: <141384.rc727384219@nixpkgs.nixlore.dev>
References: <141384@nixpkgs.nixlore.dev> <141384.rc727384219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141384#discussion_r727399643
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2544,6 +2544,8 @@ with pkgs;
>  
>    dale = callPackage ../development/compilers/dale { };
>  
> +  damon = callPackage ../tools/admin/damon/default.nix { };

fixed
