From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 09:50:31 +0000
Message-ID: <120763.rc621052013@nixpkgs.nixlore.dev>
In-Reply-To: <120763.patch.117315c7954d@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.patch.117315c7954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r621052013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11496,6 +11496,8 @@ in
>    sbcl_2_1_2 = callPackage ../development/compilers/sbcl/2.1.2.nix {};
>    sbcl = sbcl_2_1_2;
>  
> +  roswell = callPackage ../development/roswell/default.nix {};

```suggestion
  roswell = callPackage ../development/roswell/default.nix { };
```
