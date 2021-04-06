From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: 1.10.0 -> 2.0.0
Date: Tue, 06 Apr 2021 01:08:28 +0000
Message-ID: <116831.rc607421152@nixpkgs.nixlore.dev>
In-Reply-To: <116831.patch.95794c43d96e@nixpkgs.nixlore.dev>
References: <116831@nixpkgs.nixlore.dev> <116831.patch.95794c43d96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116831#discussion_r607421152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -478,6 +478,8 @@ in {
>  
>    arrow = callPackage ../development/python-modules/arrow { };
>  
> +  arrow_v1 = callPackage ../development/python-modules/arrow_v1 { };

```suggestion
  arrow_1 = callPackage ../development/python-modules/arrow/1.nix { };
```
