From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Tue, 25 Aug 2020 20:13:40 +0000
Message-ID: <96306.c680246027@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-680246027
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin There isn't actually a `pinentry-tty` in `all-packages.nix`
One could add
```
pinentry-tty =  (stdenv.lib.getOutput "tty" pinentry);
```
