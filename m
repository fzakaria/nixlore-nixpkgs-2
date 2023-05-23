From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gst_all_1.*,python3Packages.gst-python: 1.22.2 -> 1.22.3
Date: Tue, 23 May 2023 11:45:17 +0000
Message-ID: <233102.rc1202153337@nixpkgs.nixlore.dev>
In-Reply-To: <233102.patch.3d447156f4ee@nixpkgs.nixlore.dev>
References: <233102@nixpkgs.nixlore.dev> <233102.patch.3d447156f4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233102#discussion_r1202153337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -190,6 +190,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.lgpl2Plus;
>      platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
most others are unix. maybe a separate cleanup PR would be a good idea
