From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: update component-packages
Date: Wed, 20 Oct 2021 19:24:27 +0000
Message-ID: <142362.c947968471@nixpkgs.nixlore.dev>
In-Reply-To: <142362@nixpkgs.nixlore.dev>
References: <142362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142362#issuecomment-947968471
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Changed PR to update `synology_dsm` only and add it to `componentTests` since #142359 has been merged.
Seems like tests are passing:
> === 14317 passed, 11 skipped, 2 xfailed, 4097 warnings in 949.72s (0:15:49) ====

Will update `component-packages.nix` in other PRs as a separate commit as you suggested.
