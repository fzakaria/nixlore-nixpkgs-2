From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: 1.19.6 -> 1.19.7
Date: Wed, 08 Mar 2023 14:33:42 +0000
Message-ID: <220082.c1460252487@nixpkgs.nixlore.dev>
In-Reply-To: <220082@nixpkgs.nixlore.dev>
References: <220082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220082#issuecomment-1460252487
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we have some regressions on aarch64-linux. E.g.

- age https://hydra.nixos.org/build/211774213
- coredns https://hydra.nixos.org/build/211769869
- pcp https://hydra.nixos.org/build/211762903
- reproxy https://hydra.nixos.org/build/211760614
- vouch-proxy https://hydra.nixos.org/build/211768480

Edit: They seem to be racy.

https://hydra.nixos.org/eval/1791631
