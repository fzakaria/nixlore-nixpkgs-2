From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-ams: init at 2.8.3
Date: Fri, 27 Jan 2023 23:00:56 +0000
Message-ID: <129423.rc1089529895@nixpkgs.nixlore.dev>
In-Reply-To: <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
References: <129423@nixpkgs.nixlore.dev> <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129423#discussion_r1089529895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hp-ams/default.nix b/pkgs/os-specific/linux/hp-ams/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "http://downloads.linux.hpe.com/SDR/repo/mcp/debian/pool/non-free/hp-ams_2.8.3-3056.1ubuntu16_amd64.deb";
> +    sha256 = "sha256-6EwGC1IsMX1/aN/Qp2+NK+dvyXYsZXsm8E3uHfQSXik=";
> +  };
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontStrip = true;

```suggestion
```
or does this break things?
