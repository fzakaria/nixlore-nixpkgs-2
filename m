From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: make darwin friendly
Date: Wed, 19 May 2021 19:47:41 +0000
Message-ID: <123702.r663599677@nixpkgs.nixlore.dev>
In-Reply-To: <123702@nixpkgs.nixlore.dev>
References: <123702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123702#pullrequestreview-663599677
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm using solc for the first time.

But it compiles, and when testing hello world

(on nixos-darwin, M1 macbook pro)

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract helloWorld {
 function renderHelloWorld () public pure returns (string memory) {
   return 'helloWorld';
 }
}
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-123702]$ solc --bin -o solcoutput solc_text.sol
Compiler run successful. Artifact(s) can be found in directory solcoutput.
```

Reviewed-by: hlolli <hlolli@users.noreply.github.com>
