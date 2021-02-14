From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Sun, 14 Feb 2021 08:13:57 +0000
Message-ID: <113093.rc575771749@nixpkgs.nixlore.dev>
In-Reply-To: <113093.patch.05373b9b2db9@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev> <113093.patch.05373b9b2db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#discussion_r575771749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19245,6 +19245,8 @@ in
>  
>      tbs = callPackage ../os-specific/linux/tbs { };
>  
> +    mbp2018-bridge-drv = callPackage ../os-specific/linux/mbp-modules/mbp2018-bridge-drv { inherit kernel; };

```suggestion
    mbp2018-bridge-drv = callPackage ../os-specific/linux/mbp-modules/mbp2018-bridge-drv { };
```
