From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Fix for symlinked tempdirs
Date: Mon, 11 Sep 2023 22:41:38 +0000
Message-ID: <254435.c1714680395@nixpkgs.nixlore.dev>
In-Reply-To: <254435@nixpkgs.nixlore.dev>
References: <254435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254435#issuecomment-1714680395
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, this looks a bit like https://github.com/NixOS/nix/issues/2706, though I don't fully understand it yet.

@Atemu Is this reproducible? Edit: I can reproduce it on Linux too! Only happens in the `nix-build` though
