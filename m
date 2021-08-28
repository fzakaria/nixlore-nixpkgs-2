From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.8.2 -> 1.9.0
Date: Sat, 28 Aug 2021 13:16:13 +0000
Message-ID: <135911.c907625179@nixpkgs.nixlore.dev>
In-Reply-To: <135911@nixpkgs.nixlore.dev>
References: <135911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135911#issuecomment-907625179
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll need to see if this works reliably in the future. NixOS sets
> TERMINFO_DIRS, so there may be packages that have been patched to
> respect that, but not TERMINFO.

Seems like support for `TERMINFO` is decent as well, for example we do pass this through for `sudo`. Would be interesting to see if it work with `doas` and `TERM=foot` as well though. That's the only potential problem I can think of atm (and I guess custom libtinfo implementations which ignore `TERMINFO`?!).
