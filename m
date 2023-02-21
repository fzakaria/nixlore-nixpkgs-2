From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptonite: fix compilation with avx
Date: Tue, 21 Feb 2023 20:14:00 +0000
Message-ID: <204239.c1439037568@nixpkgs.nixlore.dev>
In-Reply-To: <204239@nixpkgs.nixlore.dev>
References: <204239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204239#issuecomment-1439037568
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cdepillabout so nothing really happened in two months and there are more and more people that need this patch. What do we do?

A lot of upstream projects don't include a patch for something downstream users “need” – our patching should be within reason.

Edit: To clarify, I still don't think it is reasonable for us to merge this revert of an upstream change without comment from upstream. Additionally, it is fair to say that the “need” for this change is exclusive to a handful of people that recompile the entirety of nixpkgs with added compiler flags. Having an overlay for that purpose is probably tolerable.
