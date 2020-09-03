From: "falkTX" <falkTX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Thu, 03 Sep 2020 11:26:08 +0000
Message-ID: <96548.c686424812@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-686424812
X-GitHub-Login: falkTX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build jack2 for armhf and aarch64 just fine.
https://github.com/moddevices/mod-plugin-builder/blob/master/plugins-dep/package/jack2mod/jack2mod.mk

set the CC, CXX and other compiler variables as usual, and it should just work.
