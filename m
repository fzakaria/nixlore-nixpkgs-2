From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.{pcmanfm-qt,lximage-qt}: add qtimageformats plugin
Date: Fri, 01 Jul 2022 18:57:05 +0000
Message-ID: <179826.rc912193667@nixpkgs.nixlore.dev>
In-Reply-To: <179826.patch.782b85a9c24f@nixpkgs.nixlore.dev>
References: <179826@nixpkgs.nixlore.dev> <179826.patch.782b85a9c24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179826#discussion_r912193667
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lximage-qt/default.nix b/pkgs/desktops/lxqt/lximage-qt/default.nix
> @@ -36,6 +37,7 @@ mkDerivation rec {
>      qttools
>      qtx11extras
>      qtsvg
> +    qtimageformats

```suggestion
    qtimageformats # add-on module to support more image file formats
```
