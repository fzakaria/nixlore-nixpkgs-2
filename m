From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Thu, 24 Aug 2023 04:05:22 +0000
Message-ID: <225191.c1690963665@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1690963665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My assumptions:
>
> - coreboot derivatives will eventually move on from coreboot 4.11 to more recent versions

This is an incorrect assumption.  Coreboot 4.12 dropped support for all the IME/PSP-free hardware.  It was a very contentious decision.  A lot of people are still very bitter about it.  Please don't reopen this old wound.

> Otherwise what is the expectation; until when do we keep this around?

Until [`gnuboot`](https://git.savannah.gnu.org/cgit/gnuboot.git) is in nixpkgs?  (It too requires GNAT).

> since gnat was already previously removed for being hard to maintain)?

The removal had more to do with nobody being motivated to fix it.  As long as @mmlb is willing to maintain it with high-quality PRs like this one I think we should merge them.  If it breaks again and @mmlb goes AWOL we can remove it again.
