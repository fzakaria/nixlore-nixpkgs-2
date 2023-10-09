From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] french-numbers: init at 1.2.0
Date: Mon, 09 Oct 2023 16:46:09 +0000
Message-ID: <259476.rc1350546694@nixpkgs.nixlore.dev>
In-Reply-To: <259476.r1664932095@nixpkgs.nixlore.dev>
References: <259476@nixpkgs.nixlore.dev> <259476.r1664932095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259476#discussion_r1350546694
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31601,6 +31601,8 @@ with pkgs;
>  
>    fnott = callPackage ../applications/misc/fnott { };
>  
> +  french-numbers = callPackage ../by-name/fr/french-numbers/package.nix { };
> +

```suggestion
```

Duplicate callPackage
