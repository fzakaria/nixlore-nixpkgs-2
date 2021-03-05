From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 15:16:41 +0000
Message-ID: <115189.rc588373107@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.0a13e98fe887@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.0a13e98fe887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r588373107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3020,6 +3020,8 @@ in {
>  
>    hsaudiotag = callPackage ../development/python-modules/hsaudiotag { };
>  
> +  hsluv = callPackage ../development/python-modules/hsluv {};

```suggestion
  hsluv = callPackage ../development/python-modules/hsluv { };
```
