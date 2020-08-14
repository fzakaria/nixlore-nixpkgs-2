From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Fri, 14 Aug 2020 20:42:18 +0000
Message-ID: <95437.rc470855853@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470808617@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470808617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470855853
X-GitHub-Login: doronbehar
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

Awesome, I linked this issue in a comment right above `intltool`. Plus, I noticed the old patch file wasn't deleted, so I deleted in last push.
