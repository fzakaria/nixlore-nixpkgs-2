From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Tue, 24 Nov 2020 09:25:39 +0000
Message-ID: <101447.c732769737@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-732769737
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your interest, @vale981!
Ideally, each PR is independent and can be applied to master alone. This one had not been such a PR, but remaining one was merged some hours ago. Thus, you can try this PR by `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 101447"` (unless you are using `nixUnstable` but you can refer to `nix shell --help` then :wink:).

In general, `nix-shell -p nixpkgs-review --run "nixpkgs-review pr <the ID of PR>"` applies the PR on top of the current `master` branch pushed at `NixOS/nixpkgs` and builds everything it will affect: the packages, their dependencies if there are no cache files on `cache.nixos.org` and their reverse-dependencies (the packages depending on them, directly or indirectly). If it succeeds, you can test the resulting executables and so on.

See https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-contributions for more description.
