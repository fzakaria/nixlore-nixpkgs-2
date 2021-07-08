From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engauge-digitizer: init at 12.1
Date: Thu, 08 Jul 2021 22:37:02 +0000
Message-ID: <129664.rc666560108@nixpkgs.nixlore.dev>
In-Reply-To: <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
References: <129664@nixpkgs.nixlore.dev> <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129664#discussion_r666560108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4350,6 +4350,8 @@ in
>      autoreconfHook = buildPackages.autoreconfHook269;
>    };
>  
> +  engauge-digitizer = callPackage ../applications/science/math/engauge-digitizer { };

```suggestion
  engauge-digitizer = libsForQt5 .callPackage ../applications/science/math/engauge-digitizer { };
```
