From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Add a .pkgs attribute
Date: Thu, 11 Nov 2021 13:40:00 +0000
Message-ID: <141604.rc747507214@nixpkgs.nixlore.dev>
In-Reply-To: <141604.patch.869909603b7e@nixpkgs.nixlore.dev>
References: <141604@nixpkgs.nixlore.dev> <141604.patch.869909603b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141604#discussion_r747507214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -83,6 +83,10 @@ in
>  
>      passthru.interpreterName = "nodejs";
>  
> +    passthru.pkgs = callPackage ../../node-packages/default.nix {

```suggestion
    passthru.pkgs = callPackage ../../node-packages {
```
