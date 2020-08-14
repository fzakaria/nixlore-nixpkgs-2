From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Fri, 14 Aug 2020 19:45:09 +0000
Message-ID: <95437.rc470833311@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470808617@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470808617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470833311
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

Without it, I get:

```
intltool-update -p -g screenkey
unable to execute 'intltool-update': No such file or directory
error: command 'intltool-update' failed with exit status 1
builder for '/nix/store/38aq4mhha8vqmh073sgmbaypl54rq6px-screenkey-1.2.drv' failed with exit code 1
```
