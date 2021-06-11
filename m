From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhash: fix static build
Date: Fri, 11 Jun 2021 23:10:49 +0000
Message-ID: <126621.r682263308@nixpkgs.nixlore.dev>
In-Reply-To: <126621@nixpkgs.nixlore.dev>
References: <126621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126621#pullrequestreview-682263308
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
$ nix-build ./nixpkgs/ -A pkgsStatic.rhash
/nix/store/pp0sfkhwxbb6qyl01lypj81yv0078n75-rhash-static-x86_64-unknown-linux-musl-1.4.1
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
