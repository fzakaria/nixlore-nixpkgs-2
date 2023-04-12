From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samtools: 1.13 -> 1.17
Date: Wed, 12 Apr 2023 12:59:01 +0000
Message-ID: <225865.c1505232913@nixpkgs.nixlore.dev>
In-Reply-To: <225865@nixpkgs.nixlore.dev>
References: <225865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225865#issuecomment-1505232913
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation of `truvari` is too old and already broken.
The failure of `python311Packages.pysam` and `python311Packages.htseq` is fixed in #222906.
The `python3Packages.cnvkit` that depends on `python3Packages.pomegranate` already failed in the test regardless of this change.

I think this PR change is good.
