From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: init at 0.0.14
Date: Sat, 30 May 2020 19:04:49 +0000
Message-ID: <89142.rc432879214@nixpkgs.nixlore.dev>
In-Reply-To: <89142.patch.c56b2821a1b6@nixpkgs.nixlore.dev>
References: <89142@nixpkgs.nixlore.dev> <89142.patch.c56b2821a1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89142#discussion_r432879214
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23755,6 +23755,8 @@ in
>  
>    leela-zero = libsForQt5.callPackage ../games/leela-zero { };
>  
> +  legendary-gl = callPackage ../games/legendary-gl { };

```suggestion
  legendary-gl = python3Packages.callPackage ../games/legendary-gl { };
```
