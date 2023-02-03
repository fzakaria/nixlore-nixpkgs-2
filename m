From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2023.2.0 -> 2023.2.1
Date: Fri, 03 Feb 2023 15:30:10 +0000
Message-ID: <214361.rc1095932337@nixpkgs.nixlore.dev>
In-Reply-To: <214361.patch.96128cb7e427@nixpkgs.nixlore.dev>
References: <214361@nixpkgs.nixlore.dev> <214361.patch.96128cb7e427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214361#discussion_r1095932337
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8620,6 +8620,8 @@ self: super: with self; {
>  
>    pyqvrpro = callPackage ../development/python-modules/pyqvrpro { };
>  
> +  pyqwiikswitch = callPackage ../development/python-modules/pyqwikswitch { };

```suggestion
  pyqwikswitch = callPackage ../development/python-modules/pyqwikswitch { };
```
