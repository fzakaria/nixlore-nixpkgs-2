From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teams-for-linux segfault when trying to share screen on Wayland
Date: Tue, 31 Jan 2023 22:49:33 +0000
Message-ID: <213058.c1411177773@nixpkgs.nixlore.dev>
In-Reply-To: <213058@nixpkgs.nixlore.dev>
References: <213058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213058#issuecomment-1411177773
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use xdg-desktop-portal-wlr and am able screen share to Teams for Linux just fine. I'll see if I can replicate this for Plasma in a VM or something in the next week or so
> 
> In the mean time, can you post the output of `strace -ff -e trace=openat teams-for-linux 2>&1 | grep -F .so` so I can see if it's failing to load some required library?

Sure https://gist.github.com/dklementowski/d7cc6083b647bc2e4fdbdeabcc977273
