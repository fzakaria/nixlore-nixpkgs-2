From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foma: init at 0.9.18alpha
Date: Thu, 07 Jan 2021 03:04:17 +0000
Message-ID: <108633.rc553083509@nixpkgs.nixlore.dev>
In-Reply-To: <108633.patch.926854440ffd@nixpkgs.nixlore.dev>
References: <108633@nixpkgs.nixlore.dev> <108633.patch.926854440ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108633#discussion_r553083509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28032,6 +28032,8 @@ in
>    fahcontrol = callPackage ../applications/science/misc/foldingathome/control.nix {};
>    fahviewer = callPackage ../applications/science/misc/foldingathome/viewer.nix {};
>  
> +  foma = callPackage ../tools/misc/foma {};

```suggestion
  foma = callPackage ../tools/misc/foma { };
```
