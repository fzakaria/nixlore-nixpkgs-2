From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 03 Jun 2022 12:31:13 +0000
Message-ID: <173613.c1145915376@nixpkgs.nixlore.dev>
In-Reply-To: <173613@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#issuecomment-1145915376
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging, I noticed that `itch-setup` (the dependency that can't be installed standalone anymore) is written in Go, just like Butler.
Should I build it from source, or is it not very important if it's not standalone? (Or should I revert its removal completely?)
EDIT: Tried to build it with Go:
```
       > go mod download: github.com/itchio/husk@v1.0.0 (replaced by ./node_modules/@itchio/husk/artifacts): reading node_modules/@itchio/husk/artifacts/go.mod: open /build/source/node_modules/@itchio/husk/artifacts/go.mod: no such file or directory
```
I'll leave it to the binary download.
