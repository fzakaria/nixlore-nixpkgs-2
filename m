From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Tue, 22 Nov 2022 21:45:05 +0000
Message-ID: <201859.rc1029849366@nixpkgs.nixlore.dev>
In-Reply-To: <201859.r1190812893@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev> <201859.r1190812893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#discussion_r1029849366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -116,9 +113,6 @@ in stdenv.mkDerivation rec {
>      shared-mime-info
>      libwebp
>      libheif
> -    python
> -    # Duplicated here because python.withPackages does not expose the dev output with pkg-config files
> -    python2.pkgs.pygtk

Lets move this behind a flag which is off by default
