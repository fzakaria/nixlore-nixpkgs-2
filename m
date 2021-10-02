From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 78.0.3904.70 -> 94.0.4606.50
Date: Sat, 02 Oct 2021 22:54:19 +0000
Message-ID: <140327.rc720738786@nixpkgs.nixlore.dev>
In-Reply-To: <140327.patch.3a5f9bd5e5b4@nixpkgs.nixlore.dev>
References: <140327@nixpkgs.nixlore.dev> <140327.patch.3a5f9bd5e5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140327#discussion_r720738786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
> @@ -3,12 +3,12 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "chromium-codecs-ffmpeg";
> -  version = "78.0.3904.70";
> +  name = "chromium-codecs-ffmpeg-extra";

```suggestion
  pname = "chromium-codecs-ffmpeg-extra";
```
