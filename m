From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: 0.3.0 -> 0.5.0
Date: Fri, 27 May 2022 17:38:31 +0000
Message-ID: <174626.rc883838480@nixpkgs.nixlore.dev>
In-Reply-To: <174626.patch.a6558445617e@nixpkgs.nixlore.dev>
References: <174626@nixpkgs.nixlore.dev> <174626.patch.a6558445617e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174626#discussion_r883838480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27937,7 +27937,9 @@ with pkgs;
>  
>    magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
>  
> -  magic-wormhole-rs = callPackage ../tools/networking/magic-wormhole-rs/default.nix { };
> +  magic-wormhole-rs = callPackage ../tools/networking/magic-wormhole-rs/default.nix {

```suggestion
  magic-wormhole-rs = callPackage ../tools/networking/magic-wormhole-rs {
```
