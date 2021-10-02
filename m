From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 78.0.3904.70 -> 94.0.4606.50
Date: Sat, 02 Oct 2021 22:55:19 +0000
Message-ID: <140327.rc720738873@nixpkgs.nixlore.dev>
In-Reply-To: <140327.patch.3a5f9bd5e5b4@nixpkgs.nixlore.dev>
References: <140327@nixpkgs.nixlore.dev> <140327.patch.3a5f9bd5e5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140327#discussion_r720738873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
> @@ -3,12 +3,12 @@
> [...]
> -  version = "78.0.3904.70";
> +  name = "chromium-codecs-ffmpeg-extra";
> +  version = "94.0.4606.50";
>  
>    src = fetchurl {
> -    url = "https://launchpadlibrarian.net/449403909/${name}-extra_${version}-0ubuntu0.16.04.2_amd64.deb";
> -    sha256 = "00j604nm49z6hbyw7xsxcvmdjf7117kb478plkpizzvmm3w72b9v";
> +    url = "https://launchpadlibrarian.net/558847674/${name}_${version}-0ubuntu0.18.04.1_amd64.deb";

```suggestion
    url = "https://launchpadlibrarian.net/558847674/${pname}_${version}-0ubuntu0.18.04.1_amd64.deb";
```
