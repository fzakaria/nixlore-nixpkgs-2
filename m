From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] natron: 2.3.15 -> 2.4.0
Date: Thu, 29 Apr 2021 23:03:57 +0000
Message-ID: <121212.rc623456870@nixpkgs.nixlore.dev>
In-Reply-To: <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev> <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212#discussion_r623456870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -55,32 +50,28 @@ let
> [...]
>      ({
>        pluginName = "io";
> -      sha256 = "OQg6a5wNy9TFFySjmgd1subvXRxY/ZnSOCkaoUo+ZaA=";
> +      sha256 = "sha256-tt+G2YqHQn8vPdiWtRYuOF3ffz9Qo19oD8Z9DsTDvQQ=";
>        nativeBuildInputs = [ pkg-config ];
>        buildInputs = [
> -        libpng ffmpeg_3 openexr opencolorio openimageio boost libGL
> +        libpng ffmpeg_4 openexr opencolorio openimageio boost libGL

```suggestion
        libpng ffmpeg openexr opencolorio openimageio boost libGL
```
