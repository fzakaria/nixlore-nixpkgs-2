From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 20:47:22 +0000
Message-ID: <111785.rc569736835@nixpkgs.nixlore.dev>
In-Reply-To: <111785.patch.3c93ee3c20fa@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.patch.3c93ee3c20fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569736835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -486,6 +486,8 @@ in {
>  
>    asyncio-throttle = callPackage ../development/python-modules/asyncio-throttle { };
>  
> +  asyncio_mqtt = callPackage ../development/python-modules/asyncio_mqtt { };

```suggestion
  asyncio-mqtt = callPackage ../development/python-modules/asyncio_mqtt { };
```

PEPXXX requires that we convert _ to -.
