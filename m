From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: init at 2021-03-06
Date: Sat, 27 Mar 2021 00:30:57 +0000
Message-ID: <117737.rc602642510@nixpkgs.nixlore.dev>
In-Reply-To: <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
References: <117737@nixpkgs.nixlore.dev> <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117737#discussion_r602642510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2439,6 +2439,8 @@ in
>  
>    g2o = libsForQt5.callPackage ../development/libraries/g2o { };
>  
> +  gb-backup = callPackage ../tools/backup/gamerbackup {};

```suggestion
  gb-backup = callPackage ../tools/backup/gamerbackup { };
```
