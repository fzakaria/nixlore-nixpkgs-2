From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Sun, 02 Jul 2023 17:49:22 +0000
Message-ID: <237651.rc1249661722@nixpkgs.nixlore.dev>
In-Reply-To: <237651.patch.daf9c822dd68@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.patch.daf9c822dd68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1249661722
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1783,6 +1783,8 @@ with pkgs;
>  
>    sitespeed-io = callPackage ../tools/networking/sitespeed-io { };
>  
> +  slipstream = callPackage ../tools/games/slipstream { };

```suggestion
  slipstream = callPackage ../tools/games/slipstream {
    jdk = jdk8;
  };
```
