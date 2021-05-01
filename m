From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:40:41 +0000
Message-ID: <121412.rc624541123@nixpkgs.nixlore.dev>
In-Reply-To: <121412.rc624540700@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.rc624540700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624541123
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7886,6 +7886,8 @@ in
>  
>    rarian = callPackage ../development/libraries/rarian { };
>  
> +  ratarmount = python3Packages.callPackage ../tools/archivers/ratarmount { };

ah, never mind, this was not in `python-modules`. Disregard
