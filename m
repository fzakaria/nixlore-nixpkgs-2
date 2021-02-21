From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberpunk-neon: init at b4b293c
Date: Sun, 21 Feb 2021 18:53:36 +0000
Message-ID: <113928.rc579849036@nixpkgs.nixlore.dev>
In-Reply-To: <113928.patch.8dc155570771@nixpkgs.nixlore.dev>
References: <113928@nixpkgs.nixlore.dev> <113928.patch.8dc155570771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113928#discussion_r579849036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20367,6 +20367,8 @@ in
>  
>    crimson = callPackage ../data/fonts/crimson {};
>  
> +  cyberpunk-neon = callPackage ../data/themes/cyberpunk-neon {};

```suggestion
  cyberpunk-neon = callPackage ../data/themes/cyberpunk-neon { };
```
