From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Sun, 22 Oct 2023 06:17:00 +0000
Message-ID: <251299.rc1367845008@nixpkgs.nixlore.dev>
In-Reply-To: <251299.rc1316813003@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev> <251299.rc1316813003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#discussion_r1367845008
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -34,6 +33,12 @@ in lib.init bootStages ++ [
>      allowCustomOverrides = true;
>    })
>  
> +  # Prevent assumptions about the number of stage from creeping back in.

Added further explanation in 4b09f4d2c303
