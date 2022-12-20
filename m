From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Tue, 20 Dec 2022 12:23:32 +0000
Message-ID: <206951.rc1053258134@nixpkgs.nixlore.dev>
In-Reply-To: <206951.patch.13bd3271d8e0@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev> <206951.patch.13bd3271d8e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#discussion_r1053258134
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -205,4 +205,22 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>  
>    discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
>  
> +  builder =

```suggestion
  # See doc/builders/special/darwin-builder.section.md
  builder =
```
