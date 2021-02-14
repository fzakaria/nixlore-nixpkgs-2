From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sun, 14 Feb 2021 11:14:10 +0000
Message-ID: <112891.c778762957@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778762957
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xaverdh, could you share your rust version of `setup-etc.pl`? I tried to estimate the effects on performance and implementation complexity of the "mutable `/etc/systemd/system`" approach, but I couldn't figure out the Perl source in a reasonable amount of time.

It currently lives  [here](https://gitlab.com/xaverdh/nixpkgs-rust/-/blob/master/setup-etc/src/main.rs). Note that it is completely untested yet though.
