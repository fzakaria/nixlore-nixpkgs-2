From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.0.0 -> 2.1.1
Date: Sat, 20 Mar 2021 23:44:38 +0000
Message-ID: <116952.rc598193176@nixpkgs.nixlore.dev>
In-Reply-To: <116952.patch.bab28cf36c8b@nixpkgs.nixlore.dev>
References: <116952@nixpkgs.nixlore.dev> <116952.patch.bab28cf36c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116952#discussion_r598193176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11936,6 +11936,8 @@ in
>  
>    astyle = callPackage ../development/tools/misc/astyle { };
>  
> +  automaticcomponenttoolkit = callPackage ../development/tools/misc/automaticcomponenttoolkit {};

```suggestion
  automaticcomponenttoolkit = callPackage ../development/tools/misc/automaticcomponenttoolkit { };
```
