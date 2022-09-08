From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix cross compilation
Date: Thu, 08 Sep 2022 19:48:53 +0000
Message-ID: <190173.rc966362062@nixpkgs.nixlore.dev>
In-Reply-To: <190173.rc965273892@nixpkgs.nixlore.dev>
References: <190173@nixpkgs.nixlore.dev> <190173.rc965273892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190173#discussion_r966362062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -24,6 +24,7 @@
>  , waylandSupport ? stdenv.isLinux
>    , wayland
>    , wayland-protocols
> +  , wayland-scanner

```
mpv-aarch64-unknown-linux-gnu> Checking for Wayland                                                      : wayland-scanner not found
mpv-aarch64-unknown-linux-gnu> You manually enabled the feature 'wayland', but the autodetection check failed.
```
