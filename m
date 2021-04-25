From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init at 0.1.1
Date: Sun, 25 Apr 2021 09:18:17 +0000
Message-ID: <120521.rc619782004@nixpkgs.nixlore.dev>
In-Reply-To: <120521.patch.5016f61b8910@nixpkgs.nixlore.dev>
References: <120521@nixpkgs.nixlore.dev> <120521.patch.5016f61b8910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120521#discussion_r619782004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30915,6 +30915,8 @@ in
>  
>    fac-build = callPackage ../development/tools/build-managers/fac {};
>  
> +  treefmt = callPackage ../development/tools/treefmt {};

```suggestion
  treefmt = callPackage ../development/tools/treefmt { };
```
