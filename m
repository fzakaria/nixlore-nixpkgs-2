From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zombietrackergps: init at 1.01
Date: Sat, 10 Oct 2020 00:37:40 +0000
Message-ID: <98689.rc502722398@nixpkgs.nixlore.dev>
In-Reply-To: <98689.patch.4436869de3e6@nixpkgs.nixlore.dev>
References: <98689@nixpkgs.nixlore.dev> <98689.patch.4436869de3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98689#discussion_r502722398
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15060,6 +15060,8 @@ in
>  
>      kreport = callPackage ../development/libraries/kreport { };
>  
> +    ldutils = qt514.callPackage ../development/libraries/ldutils { };

```suggestion
    ldutils = callPackage ../development/libraries/ldutils { };
```
