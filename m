From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: remove (v1.x)
Date: Sat, 11 Dec 2021 17:25:44 +0000
Message-ID: <150059.rc767175363@nixpkgs.nixlore.dev>
In-Reply-To: <150059.rc767103394@nixpkgs.nixlore.dev>
References: <150059@nixpkgs.nixlore.dev> <150059.rc767103394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150059#discussion_r767175363
X-GitHub-Login: roberth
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

I don't see why that would be useful. Isn't it nicer to keep the nixops attrs together? Will make the 2.0 release slightly easier.
