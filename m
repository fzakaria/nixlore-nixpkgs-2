From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 14:17:18 +0000
Message-ID: <123948.rc637409408@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.30013a617464@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.30013a617464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637409408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12095,6 +12095,8 @@ in
>      overridePlatforms = ["x86_64-linux" "x86_64-darwin"];
>    };
>  
> +  octave_kernel = callPackage ../applications/editors/jupyter-kernels/octave { };

```suggestion
  octave-kernel = callPackage ../applications/editors/jupyter-kernels/octave { };
```
