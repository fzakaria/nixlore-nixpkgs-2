From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove libco-canonical
Date: Sun, 23 May 2021 14:32:39 +0000
Message-ID: <123139.rc637555731@nixpkgs.nixlore.dev>
In-Reply-To: <123139.rc632990075@nixpkgs.nixlore.dev>
References: <123139@nixpkgs.nixlore.dev> <123139.rc632990075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123139#discussion_r637555731
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15588,8 +15588,6 @@ in
>  
>    libclxclient = callPackage ../development/libraries/libclxclient  { };
>  
> -  libco-canonical = callPackage ../development/libraries/libco-canonical { };

Ah, was reviewing an outdated PR version...
