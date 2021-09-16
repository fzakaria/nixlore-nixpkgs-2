From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Thu, 16 Sep 2021 11:37:31 +0000
Message-ID: <138028.rc710034310@nixpkgs.nixlore.dev>
In-Reply-To: <138028.rc709522568@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev> <138028.rc709522568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#discussion_r710034310
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3978,6 +3978,8 @@ in {
>  
>    kerberos = callPackage ../development/python-modules/kerberos { };
>  
> +  kerbroute = callPackage ../tools/security/kerbrute { };

my bad, it shouldn't be `python-packages.nix` because it does not have any importable module. so callPackage directly in `all-packages.nix` .
