From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Mon, 08 Mar 2021 18:13:38 +0000
Message-ID: <115422.rc589641226@nixpkgs.nixlore.dev>
In-Reply-To: <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r589641226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27421,6 +27421,8 @@ in
>  
>    shattered-pixel-dungeon = callPackage ../games/shattered-pixel-dungeon { };
>  
> +  shticker_book_unwritten = callPackage ../games/shticker_book_unwritten { };

```suggestion
  shticker-book-unwritten = callPackage ../games/shticker-book-unwritten { };
```
