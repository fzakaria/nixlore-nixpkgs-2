From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 31 Jan 2022 14:51:10 +0000
Message-ID: <141883.rc795743996@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r795743996
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +      qtimageformats = callPackage ../modules/qtimageformats.nix { };
> +      #qtlocation = callPackage ../modules/qtlocation.nix {};
> +      qtmultimedia = callPackage ../modules/qtmultimedia.nix {
> +        inherit gstreamer gst-plugins-base;
> +      };
> +
> +      # experiment
> +      qtbaseDistbuild = callPackage ../modules/qtbase.distbuild.nix {

This is probably meant for reviewing purposes, but:

```
pkgs/development/libraries/qt-6/modules/qtbase.distbuild.nix': No such file or directory
```
