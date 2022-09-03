From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sat, 03 Sep 2022 11:43:42 +0000
Message-ID: <188187.c1236103223@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1236103223
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried after the cemu upstream changes and now I can't get it to compile because it tries to find `imgui`  with cmake or pkg-config but none of them work. In arch they add [imgui-config.cmake](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=imgui) and that makes it work, should we do something like that?  

Linking @wolfangaukang as imgui maintainer, maybe he can share some light.
