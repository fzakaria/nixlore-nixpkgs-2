From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.{pcmanfm-qt,lximage-qt}: add qtimageformats plugin
Date: Fri, 01 Jul 2022 18:57:28 +0000
Message-ID: <179826.rc912193831@nixpkgs.nixlore.dev>
In-Reply-To: <179826.patch.4e9369f65e5b@nixpkgs.nixlore.dev>
References: <179826@nixpkgs.nixlore.dev> <179826.patch.4e9369f65e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179826#discussion_r912193831
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
> @@ -34,6 +35,7 @@ mkDerivation rec {
>      qtbase
>      qttools
>      qtx11extras
> +    qtimageformats

```suggestion
    qtimageformats # add-on module to support more image file formats
```
