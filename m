From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Sat, 06 May 2023 19:20:09 +0000
Message-ID: <226522.rc1186736474@nixpkgs.nixlore.dev>
In-Reply-To: <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1186736474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  src = fetchurl {
> +    url = "https://getpublii.com/download/Publii-${version}.deb";
> +    hash = "sha256-GHGXu/z2L4aJG1O1THPIxnRBdPJOIVuQsZP0zhjTZlo=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  # dontWrapGApps = true;

```suggestion
   dontWrapGApps = true;
```
