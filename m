From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 21:55:33 +0000
Message-ID: <248278.c1673969334@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673969334
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you get the error through docs generation, you'll want to use Nix `master` (or `2.18` when released) in which I've [added](https://github.com/NixOS/nix/blob/a1fdc68c655e8d7ece51b6c84796d35203386c87/doc/manual/src/release-notes/rl-next.md) the relevant attribute path to the `--show-trace`.
Otherwise the trace does not seem to contain sufficient context.
[Examples](https://hercules-ci.com/github/hercules-ci/flake.parts-website/jobs/2647)
