From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gcc: 11.2.0 -> 11.3.0" for aarch64-darwin
Date: Thu, 05 May 2022 06:29:30 +0000
Message-ID: <171611.rc865588229@nixpkgs.nixlore.dev>
In-Reply-To: <171611.patch.ec87e38d65d4@nixpkgs.nixlore.dev>
References: <171611@nixpkgs.nixlore.dev> <171611.patch.ec87e38d65d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171611#discussion_r865588229
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -52,7 +52,8 @@ with lib;
>  with builtins;
>  
>  let majorVersion = "11";
> -    version = "${majorVersion}.3.0";

Can you add a comment here as well on why older version is needed?
