From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:12:18 +0000
Message-ID: <130310.c881044617@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881044617
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, your `ls -las /nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0` seems to be empty. :O

This is what my recent install (`nix-env -iA nixos.idris2`) looks like:

```
 l /nix/store/gn1nhwqxhn687acallpaagnwm9yp1knk-idris2-0.4.0/idris2-0.4.0      Thu 15 Jul 2021 05:10:26 PM CDT
total 44K
dr-xr-xr-x 11 root root 4.0K Dec 31  1969 .
dr-xr-xr-x  5 root root 4.0K Dec 31  1969 ..
dr-xr-xr-x  8 root root 4.0K Dec 31  1969 base-0.4.0
dr-xr-xr-x 11 root root 4.0K Dec 31  1969 contrib-0.4.0
dr-xr-xr-x  2 root root 4.0K Dec 31  1969 include
dr-xr-xr-x  2 root root 4.0K Dec 31  1969 lib
dr-xr-xr-x  4 root root 4.0K Dec 31  1969 network-0.4.0
dr-xr-xr-x  3 root root 4.0K Dec 31  1969 prelude-0.4.0
dr-xr-xr-x  2 root root 4.0K Dec 31  1969 refc
dr-xr-xr-x  7 root root 4.0K Dec 31  1969 support
dr-xr-xr-x  3 root root 4.0K Dec 31  1969 test-0.4.0
```
