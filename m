From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions to replace grahamofborg-eval
Date: Sat, 28 Nov 2020 15:57:30 +0000
Message-ID: <99722.c735248454@nixpkgs.nixlore.dev>
In-Reply-To: <99722@nixpkgs.nixlore.dev>
References: <99722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99722#issuecomment-735248454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It might be possible to evaluate different prefix ranges on different nodes. I evaluated this option with nixpkgs-review. You need evaluate significantly less than half of all packages so to reduce the memory usage half.
> 
> Evaluating NixOS and the various Nixpkgs package sets sequentially could be an option?

Evaluating all packages sequentially would be quite slow. Partitioning is faster.
