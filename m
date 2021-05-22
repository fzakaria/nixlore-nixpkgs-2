From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sat, 22 May 2021 02:03:36 +0000
Message-ID: <122586.c846333145@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846333145
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked this into https://github.com/NixOS/nixpkgs/pull/123682 as 830ef64.

You can watch the evaluation on Hydra if you're interested: https://hydra.nixos.org/eval/1671982.  Note that this also includes merging `master` into` haskell-updates`, so it is possible that build failure may be from that as well.  I imagine it is unlikely that any build failures would come from this static-linking fix.

Thanks for looking into this!
