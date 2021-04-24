From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: deleted duplicate dylibbundler
Date: Sat, 24 Apr 2021 07:02:34 +0000
Message-ID: <119486.rc619601766@nixpkgs.nixlore.dev>
In-Reply-To: <119486.patch.552e196ac2ec@nixpkgs.nixlore.dev>
References: <119486@nixpkgs.nixlore.dev> <119486.patch.552e196ac2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119486#discussion_r619601766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2340,7 +2340,7 @@ in
>      enableSSH = true;
>    };
>  
> -  dylibbundler = callPackage ../tools/misc/dylibbundler { };
> +  dylibbundler = macdylibbundler;

This should go into `aliases.nix`.
