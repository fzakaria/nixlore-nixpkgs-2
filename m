From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Thu, 20 Jul 2023 09:19:09 +0000
Message-ID: <202714.rc1269187731@nixpkgs.nixlore.dev>
In-Reply-To: <202714.patch.afd6aef72e5f@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.patch.afd6aef72e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1269187731
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37724,6 +37724,8 @@ with pkgs;
>  
>    zxing-cpp = callPackage ../development/libraries/zxing-cpp { };
>  
> +  nyan = callPackage ../development/libraries/nyan { };

This file may not be entirely in alphabetical order, but there's no need to keep it at way. I'd recommend putting this in a more appropriate position.
