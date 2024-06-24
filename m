From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Storage issues on XPS 15 9560 due to kernel regression; failing cryptsetup
Date: Mon, 24 Jun 2024 16:58:11 +0000
Message-ID: <253418.c2187016109@nixpkgs.nixlore.dev>
In-Reply-To: <253418@nixpkgs.nixlore.dev>
References: <253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253418#issuecomment-2187016109
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's going to be a different bug, whatever it is. Best of luck!!

I hope you can pull kernel logs, though I understand these things have their way of making themselves hard to diagnose. A possible suggestion: can you run journalctl -f and dmesg -w over ssh from another machine, tee'd into a file, perhaps? It should at least cause logs to survive the disk screwing up, if that's in fact what's going on.
