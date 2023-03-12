From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: couchdb3 fails to build on aarch64-linux
Date: Sun, 12 Mar 2023 03:40:39 +0000
Message-ID: <210173.c1465083886@nixpkgs.nixlore.dev>
In-Reply-To: <210173@nixpkgs.nixlore.dev>
References: <210173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210173#issuecomment-1465083886
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds for me on latest master

8b6900dc2ff916fe0c8b6ed250f1ef55d9962bb2

```
nix-build --argstr system "aarch64-linux" -A couchdb3
/nix/store/7v9qb26m6pglpj0yfk4s49yyq1n75w02-couchdb-3.3.1
```
