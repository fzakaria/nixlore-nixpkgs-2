From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kdenlive Bug reporting instructions don't work
Date: Mon, 10 Aug 2020 09:06:55 +0000
Message-ID: <95027.c671243696@nixpkgs.nixlore.dev>
In-Reply-To: <95027@nixpkgs.nixlore.dev>
References: <95027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95027#issuecomment-671243696
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "/run/current-system/sw/bin/kdenlive": not in executable format: file format not recognized

This isn't specific to kdenlive, it's replicable with any binary that's been wrapped.

![image](https://user-images.githubusercontent.com/23431373/89766591-b1ec0100-daf8-11ea-8d87-bc56434e70dc.png)

A workaround I've used before is to `cat` the wrapper script, copy-paste all the exports into your shell, then run gdb on the `-wrapped` binary.

![image](https://user-images.githubusercontent.com/23431373/89767091-861d4b00-daf9-11ea-938c-166686bf7319.png)
