From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Mon, 26 Dec 2022 08:49:20 +0000
Message-ID: <203582.c1365006472@nixpkgs.nixlore.dev>
In-Reply-To: <203582@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#issuecomment-1365006472
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 203582` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

This consistently reproduces differently on my `x86_64-darwin` system: (and yes, HEAD is clean and up to date)
- `nixpkgs-review pr 203582` fails
- `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` works
- `nix shell .#otel-cli` works

I know that macos has a very leaky sandbox, since it is usually disabled, so I am happy to take the feedback that this is broken, but it really seems like a bug in the tooling, not the derivation?
