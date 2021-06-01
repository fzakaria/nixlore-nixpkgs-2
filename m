From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: install path correction and warning about libhdhomerun version added
Date: Tue, 01 Jun 2021 13:13:02 +0000
Message-ID: <123390.rc643090133@nixpkgs.nixlore.dev>
In-Reply-To: <123390.patch.5016b92a89b3@nixpkgs.nixlore.dev>
References: <123390@nixpkgs.nixlore.dev> <123390.patch.5016b92a89b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123390#discussion_r643090133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hdhomerun-config-gui/default.nix b/pkgs/applications/video/hdhomerun-config-gui/default.nix
> @@ -1,12 +1,15 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> +
> +# Version of libhdhomerun need to match the version of this package for successful build
> +
>    pname = "hdhomerun-config-gui";
> -  version = "20200907";
> +  version = "20210224";

```suggestion
  # Version of libhdhomerun need to match the version of this package for successful build
  version = "20210224";
```
