From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.barcodenumber: init at 0.5.0
Date: Sat, 22 Jul 2023 04:37:36 +0000
Message-ID: <242577.rc1271242975@nixpkgs.nixlore.dev>
In-Reply-To: <242577.rc1271241430@nixpkgs.nixlore.dev>
References: <242577@nixpkgs.nixlore.dev> <242577.rc1271241430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242577#discussion_r1271242975
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1221,6 +1221,8 @@ self: super: with self; {
>  
>    baron = callPackage ../development/python-modules/baron { };
>  
> +  barcodenumber = callPackage ../development/python-modules/barcodenumber { };

Addressed in [force-push](https://github.com/NixOS/nixpkgs/compare/f7b3e41bc47396709912797dec5080d2ccc99943..af331302bfa396a9fc0a387522b4aba0f896b535)
