From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: init at unstable-2023-08-25
Date: Thu, 07 Sep 2023 08:49:53 +0000
Message-ID: <251051.rc1318294789@nixpkgs.nixlore.dev>
In-Reply-To: <251051.patch.7d79717584db@nixpkgs.nixlore.dev>
References: <251051@nixpkgs.nixlore.dev> <251051.patch.7d79717584db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251051#discussion_r1318294789
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13932,6 +13932,8 @@ with pkgs;
>  
>    transifex-cli = callPackage ../applications/misc/transifex-cli { };
>  
> +  translateLocally = callPackage ../applications/misc/translateLocally { };

```suggestion
  translatelocally = callPackage ../applications/misc/translatelocally { };
```

Also `translateLocally` -> `translatelocally` for the folder.
