From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Mon, 19 Apr 2021 10:49:07 +0000
Message-ID: <117447.rc615742035@nixpkgs.nixlore.dev>
In-Reply-To: <117447.rc615720116@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.rc615720116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r615742035
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10590,6 +10590,8 @@ in
>  
>    knightos-z80e = callPackage ../development/tools/knightos/z80e { };
>  
> +  koka = haskellPackages.callPackage ../development/compilers/koka { };

I've created a pr now: https://github.com/NixOS/nixpkgs/pull/119857
