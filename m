From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipreqs: use python3
Date: Sun, 01 Nov 2020 22:50:40 +0000
Message-ID: <102389.rc515683264@nixpkgs.nixlore.dev>
In-Reply-To: <102389.rc515682566@nixpkgs.nixlore.dev>
References: <102389@nixpkgs.nixlore.dev> <102389.rc515682566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102389#discussion_r515683264
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6410,7 +6410,7 @@ in
>  
>    pipr = callPackage ../applications/misc/pipr { };
>  
> -  pipreqs = callPackage ../tools/misc/pipreqs { };
> +  pipreqs = python3Packages.callPackage ../tools/misc/pipreqs { };

should we remove the examples in documentation then?
