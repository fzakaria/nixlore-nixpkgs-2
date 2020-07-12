From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03]: haskellPackages.lambdabot: Drop broken overrides
Date: Sun, 12 Jul 2020 02:21:39 +0000
Message-ID: <92963.c657163915@nixpkgs.nixlore.dev>
In-Reply-To: <92963@nixpkgs.nixlore.dev>
References: <92963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92963#issuecomment-657163915
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Thanks for trying to fix this up.

Just to be clear, in this PR you're not trying to get `haskellPackages.lambdabot` compiling, you're just trying to get rid of the use of the non-existing `hslogger_1_3_0_0` attribute?

In that case, I think this PR looks good, and [`nix-env --query --available --out-path --file ./. --show-trace`](https://functor.tokyo/blog/2020-06-02-evaluating-nixpkgs) is now able to be run successfully.
