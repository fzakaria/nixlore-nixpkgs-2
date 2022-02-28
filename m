From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.15.0 -> 0.17.0
Date: Mon, 28 Feb 2022 15:56:50 +0000
Message-ID: <161956.r895271842@nixpkgs.nixlore.dev>
In-Reply-To: <161956@nixpkgs.nixlore.dev>
References: <161956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161956#pullrequestreview-895271842
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 161956` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- signald

Eventually we should figure out how to make it not be "unversioned":
```
$ ./results/signald/bin/signald
08:55:45.492 [main] INFO  io.finn.signald.Config - the default socket path has changed. For previous behavior, use --system-socket. See https://signald.org/articles/protocol/#socket-file-location
08:55:45.951 [main] INFO  io.finn.signald.db.AccountsTable - migrating account if needed: **********57/**********************************f8
08:55:45.998 [main] INFO  io.finn.signald.AccountRepair - refreshing all groups for account **********************************f8 (info at https://gitlab.com/signald/signald/-/issues/271)
08:55:46.209 [main] INFO  io.finn.signald.AccountRepair - clearing all sender key shared state to make sure they get re-shared
08:55:46.219 [main] INFO  io.finn.signald.Main - Binding to socket /run/user/1000/signald/signald.sock
08:55:46.237 [main] INFO  io.finn.signald.Main - Started signald unversioned
```
but that can wait for now.

Reviewed-by: sumnerevans <sumnerevans@users.noreply.github.com>
