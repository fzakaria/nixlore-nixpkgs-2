From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Fri, 14 Jan 2022 10:51:09 +0000
Message-ID: <154938.c1013013297@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1013013297
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using that command it built just fine and I couldn't reproduce your issue:

```
λ cat /etc/nix/registry.json | jq '.flakes[] | select(.from.id=="nixpkgs") | .to.rev' -r
78cd22c1b8604de423546cd49bfe264b786eca13
```
