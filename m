From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.svglib: init at 1.0.0
Date: Mon, 17 Aug 2020 00:40:41 +0000
Message-ID: <95632.rc471181994@nixpkgs.nixlore.dev>
In-Reply-To: <95632.patch.d407f72c91e0@nixpkgs.nixlore.dev>
References: <95632@nixpkgs.nixlore.dev> <95632.patch.d407f72c91e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95632#discussion_r471181994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6550,6 +6550,8 @@ in {
>  
>    stevedore = callPackage ../development/python-modules/stevedore {};
>  
> +  svglib = callPackage ../development/python-modules/svglib {};

```suggestion
  svglib = callPackage ../development/python-modules/svglib { };
```
