From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Sat, 10 Oct 2020 18:46:02 +0000
Message-ID: <100141.c706594381@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-706594381
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm the test is actually tricky. It uses `launch` which does not support the `xmonad` command line options..
There probably was a reason why `launch` was used instead of the standard `xmonad` entry point, but lets see.

(I can't run the tests locally atm because `qemu` is broken on my hardware – gives me a kernel panic)
