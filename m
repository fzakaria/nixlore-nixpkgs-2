From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.3165 -> 1.7.3331
Date: Sun, 18 Sep 2022 18:03:44 +0000
Message-ID: <191793.c1250358198@nixpkgs.nixlore.dev>
In-Reply-To: <191793@nixpkgs.nixlore.dev>
References: <191793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191793#issuecomment-1250358198
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, unfortunately I'm getting 
```
Switched to a new branch 'fetchgit'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/1d62jjdwnr344wdylw5y8pakwf9cs1bf-source.drv':
         specified: sha256-leSNs8RFoEMvQMjvUdNb/YT22VOnleOnyQkF3XvQGw4=
            got:    sha256-W2FznkcKKl3Lzlg1LXdQxfYqRyX0UXY4MN19NJIR5p8=
error: 1 dependencies of derivation '/nix/store/9jaicyz4wlgf35f6fj79f1g4jkhd9xxb-pcsx2-1.7.3323.drv' failed to build
```
when trying to build.
