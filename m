From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Wed, 10 Jan 2024 15:50:32 +0000
Message-ID: <223064.c1885118515@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1885118515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't it already work this way out of the box?

```nix
nix-repl> { type = "derivation"; outPath = "hi"; foo = throw "foo"; } == { type = "derivation"; outPath = "hi"; bar = throw "bar"; } 
true
```
