From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: vulkan renderer dependency
Date: Mon, 20 Nov 2023 22:06:12 +0000
Message-ID: <222396.rc1399809721@nixpkgs.nixlore.dev>
In-Reply-To: <222396.r1740784155@nixpkgs.nixlore.dev>
References: <222396@nixpkgs.nixlore.dev> <222396.r1740784155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222396#discussion_r1399809721
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34623,6 +34623,7 @@ with pkgs;
>    };
>  
>    parsec-bin = callPackage ../applications/misc/parsec/bin.nix {
> +    inherit (gnome) zenity;

```suggestion
```
