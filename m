From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensible-utils: init at 0.0.18
Date: Wed, 21 Jun 2023 12:25:42 +0000
Message-ID: <237715.rc1236916719@nixpkgs.nixlore.dev>
In-Reply-To: <237715.patch.317c072d7de1@nixpkgs.nixlore.dev>
References: <237715@nixpkgs.nixlore.dev> <237715.patch.317c072d7de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237715#discussion_r1236916719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1162,6 +1162,8 @@ with pkgs;
>  
>    closureInfo = callPackage ../build-support/closure-info.nix { };
>  
> +  sensibleUtils = callPackage ../tools/misc/sensible-utils { };

```suggestion
  sensible-utils = callPackage ../tools/misc/sensible-utils { };
```
that makes more sense and also auto triggers ofborg.
