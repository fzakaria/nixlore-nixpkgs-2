From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] haskellPackages: update stackage and hackage
Date: Sun, 26 Sep 2021 19:56:39 +0000
Message-ID: <138596.c927361282@nixpkgs.nixlore.dev>
In-Reply-To: <138596@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596#issuecomment-927361282
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like all serious build failures and regressions have been fixed. I want to focus on finishing this iteration up now.

You can check on the state of the jobset using this view: <https://hydra.nixos.org/eval/1708385?compare=1706329>. It compares to the evaluation of the last iteration just before merging, so excludes the noise the GHC-related rebuilds and staging-next caused.

If you see anything concerning, feel free to point it out and/or fix it. I'll try to do remaining cleanups and merging tomorrow.

*Edit: new evaluation*
