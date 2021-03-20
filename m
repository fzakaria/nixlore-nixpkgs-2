From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Sat, 20 Mar 2021 15:47:25 +0000
Message-ID: <115261.rc598126656@nixpkgs.nixlore.dev>
In-Reply-To: <115261.patch.5977b9e2ec24@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.patch.5977b9e2ec24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r598126656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2247,6 +2247,8 @@ in
>  
>    edac-utils = callPackage ../os-specific/linux/edac-utils { };
>  
> +  eddy = libsForQt5.callPackage ../applications/graphics/eddy {};

```suggestion
  eddy = libsForQt5.callPackage ../applications/graphics/eddy { };
```
