From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.7 -> 21.2.1
Date: Wed, 04 Aug 2021 20:41:14 +0000
Message-ID: <130259.rc682944105@nixpkgs.nixlore.dev>
In-Reply-To: <130259.patch.8761186f0a69@nixpkgs.nixlore.dev>
References: <130259@nixpkgs.nixlore.dev> <130259.patch.8761186f0a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130259#discussion_r682944105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -45,7 +45,7 @@ self = stdenv.mkDerivation {
>        "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
>        "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
>      ];
> -    sha256 = "0dwyk7cxlwna24ap23i8i92a2qcc6xhp16i03zzakpqiz4i03jxi";
> +    sha256 = "09nlyjw6pjn4fr3adxxqnlm56kbas0lqrh022sdnkrxqyh1cicqc";
>    };
>  
>    prePatch = "patchShebangs .";

```suggestion
  postPatch = "
    patchShebangs .
  '';
```
otherwise patches might not apply and also we should be more specific what is being patched.
