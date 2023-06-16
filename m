From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 1.0.8 -> 8.3.3
Date: Fri, 16 Jun 2023 08:58:27 +0000
Message-ID: <237663.rc1231982247@nixpkgs.nixlore.dev>
In-Reply-To: <237663.patch.1c30b4b8287c@nixpkgs.nixlore.dev>
References: <237663@nixpkgs.nixlore.dev> <237663.patch.1c30b4b8287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237663#discussion_r1231982247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -1,12 +1,13 @@
> [...]
> +  version = "8.3.2";
>  
>    src = fetchurl {
> -    url = "https://electron-dl.todoist.com/linux/Todoist-${version}.AppImage";
> -    sha256 = "sha256-DfNFDiGYTFGetVRlAjpV/cdWcGzRDEGZjR0Dc9aAtXc=";
> +    # https://electron-dl.todoist.com/linux/Todoist-linux-x86_64-8.3.2.AppImage
> +    url = "https://electron-dl.todoist.com/linux/Todoist-linux-x86_64-${version}.AppImage";
> +    sha256 = "sha256-ASkjk/gTrwb7a99FcXwkue8Ds59Wvzi+YEmmjiGqv2o=";

```suggestion
    hash = "sha256-ASkjk/gTrwb7a99FcXwkue8Ds59Wvzi+YEmmjiGqv2o=";
```
might as well
