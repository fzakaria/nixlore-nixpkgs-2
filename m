From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: remove (v1.x)
Date: Sat, 11 Dec 2021 07:12:27 +0000
Message-ID: <150059.rc767103394@nixpkgs.nixlore.dev>
In-Reply-To: <150059.patch.b0dbf34c302f@nixpkgs.nixlore.dev>
References: <150059@nixpkgs.nixlore.dev> <150059.patch.b0dbf34c302f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150059#discussion_r767103394
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32548,7 +32548,7 @@ with pkgs;
>  
>    nixStatic = pkgsStatic.nix;
>  
> -  nixops = callPackage ../tools/package-management/nixops { };
> +  nixops = builtins.throw "The NixOps 1.x branch is unmaintained and unsupported. Please upgrade to nixopsUnstable and contribute to the NixOps 2 release.";

This can go in aliases, I think.
