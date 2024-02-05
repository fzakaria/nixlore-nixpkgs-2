From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Mon, 05 Feb 2024 19:23:27 +0000
Message-ID: <171666.c1927876614@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#issuecomment-1927876614
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> man should not be split from binaries unless it's been tested that `man $command` still works in `nix-shell`.

I disabled the man documentation in main system, then ran the command:
```
  nix shell -f ./default.nix man nano
```
Everything seems to be working.
