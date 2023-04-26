From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Wed, 26 Apr 2023 10:08:32 +0000
Message-ID: <227383.c1523156462@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#issuecomment-1523156462
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we merge this?

It may have to wait until after the 23.05 release five weeks from now.

This PR triggers a rebuild of every single package in the entirety of nixpkgs.  That is a massive amount of recompiling in order to fix a problem on a platform for which Hydra does not generate binaries -- during a time when those builders are most needed for generating signed binaries.
