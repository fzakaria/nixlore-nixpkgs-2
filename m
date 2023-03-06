From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vokoscreen-ng: 3.0.8 -> 3.5.0
Date: Mon, 06 Mar 2023 13:42:11 +0000
Message-ID: <219070.rc1126430148@nixpkgs.nixlore.dev>
In-Reply-To: <219070.patch.66d76e262cd9@nixpkgs.nixlore.dev>
References: <219070@nixpkgs.nixlore.dev> <219070.patch.66d76e262cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219070#discussion_r1126430148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -15,36 +15,32 @@
>  , gst-plugins-good
>  , gst-plugins-bad
>  , gst-plugins-ugly
> +, wayland
> +, wrapQtAppsHook
>  }:
>  mkDerivation rec {

```suggestion
}:

mkDerivation rec {
```
