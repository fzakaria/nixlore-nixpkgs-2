From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Fri, 17 Sep 2021 01:21:45 +0000
Message-ID: <138028.rc710634850@nixpkgs.nixlore.dev>
In-Reply-To: <138028.rc709541633@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev> <138028.rc709541633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#discussion_r710634850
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

it is called `kerbrute`. fixed it.
