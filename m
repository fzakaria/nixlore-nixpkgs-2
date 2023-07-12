From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] johnny-reborn: init at unstable-2020-12-06
Date: Wed, 12 Jul 2023 01:11:28 +0000
Message-ID: <242958.rc1260443444@nixpkgs.nixlore.dev>
In-Reply-To: <242958.patch.417565c1e7db@nixpkgs.nixlore.dev>
References: <242958@nixpkgs.nixlore.dev> <242958.patch.417565c1e7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242958#discussion_r1260443444
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2730,6 +2730,12 @@ with pkgs;
>  
>    ytree = callPackage ../applications/file-managers/ytree { };
>  
> +  ### APPLICATIONS/MISC
> +
> +  johnny-reborn_engine = callPackage ../applications/misc/johnny-reborn { };

```suggestion
  johnny-reborn-engine = callPackage ../applications/misc/johnny-reborn { };
```
