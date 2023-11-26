From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sun, 26 Nov 2023 19:54:52 +0000
Message-ID: <254405.c1826881339@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1826881339
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to weigh in in support of this PR. It may not solve all problems around hidden mutable state, but it's a big step in that direction. It's not only more predictable, it's also a significant improvement for anyone using NixOS on a machine that's small enough that it would be inconvenient to keep more than one version of nixpkgs built at once (in my experience that threshold is around 20 GiB of storage).
