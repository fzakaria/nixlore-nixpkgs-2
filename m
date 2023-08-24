From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Thu, 24 Aug 2023 12:39:15 +0000
Message-ID: <250939.rc1304260888@nixpkgs.nixlore.dev>
In-Reply-To: <250939.patch.aba1c995d4b1@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev> <250939.patch.aba1c995d4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#discussion_r1304260888
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -376,6 +376,8 @@ with pkgs;
>  
>    circumflex = callPackage ../applications/networking/circumflex { };
>  
> +  citorn = callPackage ../tools/misc/citron { };

:)

```suggestion
  citron = callPackage ../tools/misc/citron { };
```
