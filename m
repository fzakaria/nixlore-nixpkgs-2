From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: minbrowser
Date: Tue, 02 May 2023 18:58:48 +0000
Message-ID: <229341.c1531993341@nixpkgs.nixlore.dev>
In-Reply-To: <229341@nixpkgs.nixlore.dev>
References: <229341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229341#issuecomment-1531993341
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Nix file I used with help of ChatGPT:

Sorry to say, but ChatGPT wasted your time here. Putting Python2 in the dependencies should have been the first red flag, attempting to install npm dependencies during the build the second red flag and creating an AppImage the third ...

That said, have a look at how other packages (e.g. [newman](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/web/newman)) use node2nix to pre-download all build dependencies. Same for using electron. The [AUR PKBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=min) also suggest you probably need to pin electron to electron_19.
