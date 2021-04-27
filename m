From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Tue, 27 Apr 2021 07:18:11 +0000
Message-ID: <120802.rc620930842@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.5eefe24c94d4@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.5eefe24c94d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r620930842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -1,34 +1,44 @@
> [...]
>  stdenv.mkDerivation rec {
> -
>    pname = "wxSVG";
>    srcName = "wxsvg-${version}";
>    version = "1.5.22";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/wxsvg/wxsvg/${version}/${srcName}.tar.bz2";

```suggestion
    url = "mirror://sourceforge/project/wxsvg/wxsvg/${version}/wxsvg-${version}.tar.bz2";
```
