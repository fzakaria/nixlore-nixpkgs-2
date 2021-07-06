From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt_8: init at 8.0.1
Date: Tue, 06 Jul 2021 15:01:20 +0000
Message-ID: <129378.rc664637597@nixpkgs.nixlore.dev>
In-Reply-To: <129378.patch.fe0d2fba614e@nixpkgs.nixlore.dev>
References: <129378@nixpkgs.nixlore.dev> <129378.patch.fe0d2fba614e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129378#discussion_r664637597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15051,9 +15051,10 @@ in
>  
>    flyway = callPackage ../development/tools/flyway { };
>  
> -  inherit (callPackages ../development/libraries/fmt { }) fmt_7;
> +  inherit (callPackages ../development/libraries/fmt { }) fmt_7 fmt_8;
>  
>    fmt = fmt_7;
> +  fmt8 = fmt_8;

```suggestion
```
We don't need this alias.
