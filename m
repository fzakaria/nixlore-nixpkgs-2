From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Wed, 06 Sep 2023 06:48:27 +0000
Message-ID: <251299.rc1316813003@nixpkgs.nixlore.dev>
In-Reply-To: <251299.patch.232fdd8f3ae3@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev> <251299.patch.232fdd8f3ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#discussion_r1316813003
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -34,6 +33,12 @@ in lib.init bootStages ++ [
>      allowCustomOverrides = true;
>    })
>  
> +  # Prevent assumptions about the number of stage from creeping back in.

```suggestion
  # Prevent assumptions about the number of stages from creeping back in.
```
