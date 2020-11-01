From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stunnel service: allow specifying listening ip
Date: Sun, 01 Nov 2020 17:21:52 +0000
Message-ID: <99003.c720122218@nixpkgs.nixlore.dev>
In-Reply-To: <99003@nixpkgs.nixlore.dev>
References: <99003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99003#issuecomment-720122218
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we want to also document this behavior? It's quite unconventional to not put IPv6 addresses in square brackets (which will break). Otherwise, this looks fine.

Good point, I've updated the description to the following (and rebased to master while I was at it)
```
On which [host:]port stunnel should listen for incoming TLS connections.
Note that unlike other softwares stunnel ipv6 address need no brackets,
so to listen on all IPv6 addresses on port 1234 one would use ':::1234'.
```

Thanks!
