From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Thu, 07 Apr 2022 20:14:58 +0000
Message-ID: <167526.c1092160412@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1092160412
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4g Since this is NixOS and we have the boon of input-reproducibility and a binary cache, could you post:

* the nixpkgs commit you are on
* the nix store path of your chromium binary

This will make it even easier for others to reproduce.

You may also be able to get the stack trace with GDB using `gdb --args chromium`, use `run`, make the segfault happen, and use `backtrace` in GDB.
