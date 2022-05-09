From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raven-reader: init at 1.0.72
Date: Mon, 09 May 2022 13:54:26 +0000
Message-ID: <172021.rc868041856@nixpkgs.nixlore.dev>
In-Reply-To: <172021.patch.1905c075b014@nixpkgs.nixlore.dev>
References: <172021@nixpkgs.nixlore.dev> <172021.patch.1905c075b014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172021#discussion_r868041856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/raven-reader/default.nix b/pkgs/applications/networking/newsreaders/raven-reader/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "raven-reader";
> +  version = "1.0.72";
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/hello-efficiency-inc/${pname}/releases/download/v${version}/Raven-Reader-${version}.AppImage";

```suggestion
    url = "https://github.com/hello-efficiency-inc/raven-reader/releases/download/v${version}/Raven-Reader-${version}.AppImage";
```
