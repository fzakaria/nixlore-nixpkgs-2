From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 0.7 -> 0.8
Date: Wed, 14 Dec 2022 20:49:44 +0000
Message-ID: <204820.rc1048959508@nixpkgs.nixlore.dev>
In-Reply-To: <204820.patch.0ea5aa9de24f@nixpkgs.nixlore.dev>
References: <204820@nixpkgs.nixlore.dev> <204820.patch.0ea5aa9de24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204820#discussion_r1048959508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -1,35 +1,23 @@
> [...]
> -  installPhase = ''
> -    runHook preInstall
> -
> -    mkdir -p $out/bin
> -    cp openrgb $out/bin
> -
> -    substituteInPlace 60-openrgb.rules \
> +  preInstall = ''

```suggestion
  postPatch = ''
```
or do these files not exist at this point?
