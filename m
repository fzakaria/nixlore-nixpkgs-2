From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightworks: 2021.2.1 -> 2022.1.1
Date: Fri, 11 Mar 2022 17:41:43 +0000
Message-ID: <163573.rc824936127@nixpkgs.nixlore.dev>
In-Reply-To: <163573.patch.1bc55549b010@nixpkgs.nixlore.dev>
References: <163573@nixpkgs.nixlore.dev> <163573.patch.1bc55549b010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163573#discussion_r824936127
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
> @@ -23,15 +23,15 @@ let
> [...]
>  
>      src =
>        if stdenv.hostPlatform.system == "x86_64-linux" then
>          fetchurl {
> -          url = "https://cdn.lwks.com/releases/${version}/lightworks_${lib.versions.majorMinor version}_r${rev}.deb";
> -          sha256 = "sha256-GkTg43IUF1NgEm/wT9CZw68Dw/R2BYBU/F4bsCxQowQ=";
> +          url = "https://cdn.lwks.com/releases/${version}/lightworks_${version}_r${rev}.deb";
> +          sha256 = "sha256-f2lxfv0sFESpDnINDKlfVcR0pySAueMeOMbkgBWzz7Q=";

```diff
-          sha256 = "sha256-f2lxfv0sFESpDnINDKlfVcR0pySAueMeOMbkgBWzz7Q=";
+          sha256 = "f2lxfv0sFESpDnINDKlfVcR0pySAueMeOMbkgBWzz7Q=";
```
