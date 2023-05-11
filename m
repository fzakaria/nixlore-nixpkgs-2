From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Thu, 11 May 2023 09:09:08 +0000
Message-ID: <231252.rc1190872841@nixpkgs.nixlore.dev>
In-Reply-To: <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1190872841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10158,6 +10158,7 @@ self: super: with self; {
>  
>    qtconsole = callPackage ../development/python-modules/qtconsole { };
>  
> +  qtile-unwrapped = callPackage ../development/python-modules/qtile { };

```suggestion
  qtile = callPackage ../development/python-modules/qtile { };
```
