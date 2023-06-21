From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 13:31:50 +0000
Message-ID: <238777.rc1237009932@nixpkgs.nixlore.dev>
In-Reply-To: <238777.r1490746166@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.r1490746166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237009932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -384,6 +384,8 @@ in {
>  
>      v4l2loopback = callPackage ../os-specific/linux/v4l2loopback { };
>  
> +    esdm_es = callPackage ../os-specific/linux/esdm_es {};

```suggestion
    esdm-es = callPackage ../os-specific/linux/esdm-es {};
```
