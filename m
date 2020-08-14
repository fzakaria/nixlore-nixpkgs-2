From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Fri, 14 Aug 2020 20:03:44 +0000
Message-ID: <95437.rc470840918@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470808617@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470808617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470840918
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,55 +1,65 @@
> [...]
> -      inherit libX11 libXtst;
> -    })
> -  ];
> -
>    nativeBuildInputs = [
> -    distutils_extra
> -    setuptools-git
>      intltool

Hmm, looks like they use this old thing: https://bazaar.launchpad.net/~registry/python-distutils-extra/debian/files

They should probably switch to something more modern but in the meanwhile we will have to keep this here :crying_cat_face:
