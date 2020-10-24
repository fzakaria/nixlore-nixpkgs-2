From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-folder2channel: init
Date: Sat, 24 Oct 2020 13:57:46 +0000
Message-ID: <101524.rc511464172@nixpkgs.nixlore.dev>
In-Reply-To: <101524.rc511387551@nixpkgs.nixlore.dev>
References: <101524@nixpkgs.nixlore.dev> <101524.rc511387551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101524#discussion_r511464172
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-folder2channel/default.nix b/pkgs/tools/package-management/nix-folder2channel/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  stdenv, writeScriptBin, buildEnv,
> +  git,
> +}:

Hi @SuperSandro2000, thanks for review. 
I have tried nixpkgs-fmt(1.0.0), but it always gives me a strange format like this.
```
 { stdenv
 , writeScriptBin
 , buildEnv
 , git
 ,
 }:
```
May you teach me how to set up `nixpkgs-fmt` to get a compact format.  Thanks.
This is the command I used `nixpkgs-fmt default.nix`
