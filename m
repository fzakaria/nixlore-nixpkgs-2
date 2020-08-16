From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Sun, 16 Aug 2020 14:20:54 +0000
Message-ID: <95437.rc471118604@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470892396@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470892396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r471118604
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,50 +1,60 @@
> [...]
> -
>    nativeBuildInputs = [
> -    distutils_extra
> -    setuptools-git
> +    # Shouldn't be needed once https://gitlab.com/screenkey/screenkey/-/issues/122 is fixed.
>      intltool
> -
> +    file

I had a slight feeling that it's related to `distutils_extra`, and I searched via the web interface at https://bazaar.launchpad.net/~registry/python-distutils-extra/debian/files but I couldn't find any evidence of this to be the cause :/. Perhaps we can hope that my comment mentioning https://gitlab.com/screenkey/screenkey/-/issues/122 is good enough?
