From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 16:40:28 +0000
Message-ID: <116578.c888456782@nixpkgs.nixlore.dev>
In-Reply-To: <116578@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#issuecomment-888456782
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have once again squashed the history and have added two new co-authors (Since I got quite a bit of help from various channels with this module).

In addition to the squash, I've added the test to `nixos/tests/all-tests.nix` which I had forgotten to do previously.

Now, anyone can reproduce the test like so:
`nix build github:matthewcroughan/nixpkgs/node-red-service#nixosTests.node-red`
