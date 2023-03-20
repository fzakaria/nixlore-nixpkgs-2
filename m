From: "0xnetfox" <0xnetfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solana: merge `solana-validator` and `solana-testnet-cli` into one package
Date: Mon, 20 Mar 2023 07:46:12 +0000
Message-ID: <222144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222144
X-GitHub-Login: 0xnetfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At the moment there are 2 different packages that build the same solana CLI binary, `solana-testnet-cli` and `solana-validator`. The only difference between the two is that `solana-validator` is capable of building the whole solana tool suite by default, while `solana-testnet-cli` only builds the main binary. Both are slightly outdated.

`solana-testnet-cli` is maintained by @happysalada while `solana-validator` is maintained by @0xperp . I would like to merge these two packages into one and re-brand it as `solana-cli`, which is the most generic name for the whole tool-suite.

I can do the changes myself, but wanted to make sure first that both of the initial maintainers are ok with it and I'm not breaking anything ! :D My plan is to take `solana-validator` as base, since it builds the whole tool suite, then apply the changes from `solana-testnet-cli` to make it darwin compatible, and update the version to the latest mainnet one.

So yeah, let me know if this is the best course of action in your opinion and if I can go ahead with it :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222144
