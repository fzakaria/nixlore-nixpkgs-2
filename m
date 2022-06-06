From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] map: init at 0.1.1
Date: Mon, 06 Jun 2022 16:34:27 +0000
Message-ID: <176552.rc890329669@nixpkgs.nixlore.dev>
In-Reply-To: <176552.patch.9b9faa5bf85b@nixpkgs.nixlore.dev>
References: <176552@nixpkgs.nixlore.dev> <176552.patch.9b9faa5bf85b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176552#discussion_r890329669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2980,6 +2980,8 @@ with pkgs;
>  
>    clac = callPackage ../tools/misc/clac {};
>  
> +  map_cmd = callPackage ../tools/misc/map_cmd {};

```suggestion
  map-cli = callPackage ../tools/misc/map {};
```
or map-xargs or map-cmd
