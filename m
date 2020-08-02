From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyHS100: init at 0.3.5.1
Date: Sun, 02 Aug 2020 09:49:55 +0000
Message-ID: <94483.rc464057000@nixpkgs.nixlore.dev>
In-Reply-To: <94483.patch.c104506df697@nixpkgs.nixlore.dev>
References: <94483@nixpkgs.nixlore.dev> <94483.patch.c104506df697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94483#discussion_r464057000
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2570,6 +2572,8 @@ in {
>  
>    pyhcl = callPackage ../development/python-modules/pyhcl { };
>  
> +  pyHS100 = callPackage ../development/python-modules/pyHS100 { };

normalized name, so `pyhs100`
