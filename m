From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Fri, 20 Nov 2020 21:38:10 +0000
Message-ID: <103740.c731420352@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-731420352
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, there are plenty of ways to fix `cachix` quickly. One has been pointed out by @turboMaCk. Another option might be to use `overrideScope` to re-create the environment (set of versions of its dependencies) in which it builds successfully. I don't know. It doesn't feel like a big deal if `cachix` is broken for a few hours or even days on the unstable development branch. I'd rather not abort all our efforts here to avoid a problem that doesn't feel particularly major to be honest.
