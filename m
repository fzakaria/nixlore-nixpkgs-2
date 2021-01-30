From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale doesn't work when cross-compiled (for armv6/raspi0)
Date: Sat, 30 Jan 2021 04:32:45 +0000
Message-ID: <111251.c770155652@nixpkgs.nixlore.dev>
In-Reply-To: <111251@nixpkgs.nixlore.dev>
References: <111251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111251#issuecomment-770155652
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a discussion on IRC, it looks like there's no tailscale issue.

See a simple reproducer for the issue:

https://gist.github.com/samueldr/f23c6b7b31e253113a1b7d5303640312

Tested against 891f607d5301d6730cb1f9dcf3618bcb1ab7f10e
