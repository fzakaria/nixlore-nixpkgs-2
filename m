From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: junction window is slow
Date: Thu, 27 Oct 2022 02:11:13 +0000
Message-ID: <197908.c1292870795@nixpkgs.nixlore.dev>
In-Reply-To: <197908@nixpkgs.nixlore.dev>
References: <197908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197908#issuecomment-1292870795
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using plasma on unstable and I experience normal app delay. (1-2 seconds). `/nix/store/b58zd02jvalgx9ab0w13qgbg36fxzsii-junction-1.5.0/bin/re.sonny.Junction` (Maybe one or two iterations old). 

There is https://github.com/sonnyp/Junction/issues/45; however, I do not know how applicable it is. I tried to follow the steps using a shell based on the derivation (plus blueprint-compiler) but I encounter the following error

```
❯ time ./re.sonny.Junction --terminate_after_init

(re.sonny.Junction:184189): Gjs-WARNING **: 22:07:47.547: JS ERROR: TypeError: source is null
_init@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:705:1
@resource:///re/sonny/Junction/common.js:3:25
@file:///home/joshua/kde/src/Junction/re.sonny.Junction:49:6

```
(will try again tomorrow)

PS: Also thanks, I didnt realize that I needed to update junction to 1.6 (I'll try to do it soon™, .... but its a javascript dependency)
