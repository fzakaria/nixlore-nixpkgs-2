From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-plugins-good: Add optional qt5Support
Date: Sat, 23 Jan 2021 17:19:21 +0000
Message-ID: <110608.rc563176578@nixpkgs.nixlore.dev>
In-Reply-To: <110608.patch.fce7366370ae@nixpkgs.nixlore.dev>
References: <110608@nixpkgs.nixlore.dev> <110608.patch.fce7366370ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110608#discussion_r563176578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -45,6 +46,7 @@
>  
>  assert gtkSupport -> gtk3 != null;
>  assert raspiCameraSupport -> ((libraspberrypi != null) && stdenv.isLinux && stdenv.isAarch64);
> +assert lreleaseSupport -> qt5Support;

```suggestion
```
