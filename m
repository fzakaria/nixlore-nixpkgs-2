From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Sun, 08 May 2022 23:04:06 +0000
Message-ID: <153481.rc867552833@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0a9f6d1d9c7d@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0a9f6d1d9c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867552833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21589,6 +21589,8 @@ with pkgs;
>  
>    bird = callPackage ../servers/bird { };
>  
> +  bird-lg = callPackage ../servers/bird/bird-lg.nix { };

```suggestion
  bird-lg = callPackage ../servers/bird-lg { };
```
