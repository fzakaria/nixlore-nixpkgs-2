From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bitstring: 3.1.9 -> 4.0.1
Date: Mon, 28 Nov 2022 05:23:20 +0000
Message-ID: <203309.c1328562106@nixpkgs.nixlore.dev>
In-Reply-To: <203309@nixpkgs.nixlore.dev>
References: <203309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203309#issuecomment-1328562106
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The status of the broken packages:

- electrum-grs: broken because of incompatible `protobuf` version and unrelated to `bitstring` and I couldn't fix it
- esphome: broken only because `esptool` is broken
- esptool: ~~https://github.com/NixOS/nixpkgs/pull/203403~~ moved into this PR
- pynitrokey: broken only because `pythonPackages.spsdk` is broken
- pythonPackages.angrop: broken because of incompatible `angr` version and unrelated to `bitstring`, but will be fixed in https://github.com/NixOS/nixpkgs/pull/203338
- pythonPackages.cypherpunkpay: https://github.com/NixOS/nixpkgs/pull/203341
- pythonPackages.spsdk: https://github.com/NixOS/nixpkgs/pull/203343
