From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Sun, 10 Jan 2021 12:43:25 +0000
Message-ID: <107182.rc554562079@nixpkgs.nixlore.dev>
In-Reply-To: <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r554562079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12594,6 +12594,8 @@ in
>  
>    bamf = callPackage ../development/libraries/bamf { };
>  
> +  inherit (callPackages ../development/libraries/bashup-events { }) bashup-events32 bashup-events44;

```suggestion
  bashup-events32 = callPackages ../development/libraries/bashup-events/3.2.nix { }
  
   bashup-events44 = callPackages ../development/libraries/bashup-events/4.4.nix { }
```
