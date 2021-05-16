From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove libco-canonical
Date: Sun, 16 May 2021 14:21:37 +0000
Message-ID: <123139.rc633096853@nixpkgs.nixlore.dev>
In-Reply-To: <123139.rc632990075@nixpkgs.nixlore.dev>
References: <123139@nixpkgs.nixlore.dev> <123139.rc632990075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123139#discussion_r633096853
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15588,8 +15588,6 @@ in
>  
>    libclxclient = callPackage ../development/libraries/libclxclient  { };
>  
> -  libco-canonical = callPackage ../development/libraries/libco-canonical { };

https://github.com/NixOS/nixpkgs/commit/a6bf99d97bbbae9fb2e52faa751d792f8f888bf7 does this do what you mentioned?
