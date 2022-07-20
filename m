From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-glib: init at 8.0.0
Date: Wed, 20 Jul 2022 02:42:08 +0000
Message-ID: <182148.rc925111752@nixpkgs.nixlore.dev>
In-Reply-To: <182148.patch.5b2bf60e0b0a@nixpkgs.nixlore.dev>
References: <182148@nixpkgs.nixlore.dev> <182148.patch.5b2bf60e0b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182148#discussion_r925111752
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16957,6 +16957,8 @@ with pkgs;
>  
>    arrow-cpp = callPackage ../development/libraries/arrow-cpp {};
>  
> +  arrow-cpp-glib = callPackage ../development/libraries/arrow-cpp-glib {};

```suggestion
  arrow-glib = callPackage ../development/libraries/arrow-glib {};
```
https://arrow.apache.org/docs/c_glib/
