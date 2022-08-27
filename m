From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.21 -> 1.10.23
Date: Sat, 27 Aug 2022 20:12:06 +0000
Message-ID: <188523.c1229258645@nixpkgs.nixlore.dev>
In-Reply-To: <188523@nixpkgs.nixlore.dev>
References: <188523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188523#issuecomment-1229258645
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the failing tests.

Running them locally with `nix-build -A go-ethereum.tests` returns errors like

```
machine # [   34.835801] geth-mainnet-start[991]: Fatal: Error starting protocol stack: listen tcp 127.0.0.1:8551: bind: address already in use
```

but this happens for the version in master too.
