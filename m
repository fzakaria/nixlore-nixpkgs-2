From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Sat, 12 Aug 2023 20:13:10 +0000
Message-ID: <248592.c1676083079@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1676083079
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild small enough for `master`. Repointed there.

> 6 packages failed to build:

Can you post a build log for one of them? Say, `rng-tools`? Somehow it builds for me as is on `x86_64-linux`:
```
$ nix build --no-link github:NixOS/nixpkgs/pull/248592/merge#rng-tools
<ok>
```
