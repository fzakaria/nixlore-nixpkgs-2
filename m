From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Mon, 24 May 2021 15:17:41 +0000
Message-ID: <124259.rc638043415@nixpkgs.nixlore.dev>
In-Reply-To: <124259.patch.7bdda50c37f4@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev> <124259.patch.7bdda50c37f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#discussion_r638043415
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25356,6 +25356,8 @@ in
>  
>    mlocate = callPackage ../tools/misc/mlocate { };
>  
> +  plocate = callPackage ../tools/misc/plocate { };

Personally I'd prefer this either go somewhere more alphabetically appropriate or remove the newlines between `mlocate` and `plocate` like so:

```suggestion
  mlocate = callPackage ../tools/misc/mlocate { };
  plocate = callPackage ../tools/misc/plocate { };
```
