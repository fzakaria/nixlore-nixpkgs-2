From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Fri, 16 Sep 2022 09:11:37 +0000
Message-ID: <188587.rc972814607@nixpkgs.nixlore.dev>
In-Reply-To: <188587.patch.5af5661a3a99@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev> <188587.patch.5af5661a3a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#discussion_r972814607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -68,11 +69,26 @@ stdenv.mkDerivation {
> [...]
> +      name = "0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch";
> +      url = "https://sourceware.org/git/?p=binutils-gdb.git;a=patch;h=bef9ef8ca0f941d743c77cc55b5fe7985990b2a7";
> +      revert = true;
> +      excludes = [ "ChangeLog" ];
> +      #hash = "sha256-VQyyPmY1P9NT7PYwu0vqocWmQGSyt45tADe6ecTc8fk=";
> +      hash = "sha256-FcTkFK9FfbgDR6iS+H6w7KRpPo/mFJ+0u7v5EvIlecQ=";
> +    })
> +    #./0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch

```suggestion
```
