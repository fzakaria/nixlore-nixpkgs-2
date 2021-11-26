From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: pull upstream fix for ncurses-6.3
Date: Fri, 26 Nov 2021 21:08:02 +0000
Message-ID: <147499.c980435687@nixpkgs.nixlore.dev>
In-Reply-To: <147499@nixpkgs.nixlore.dev>
References: <147499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147499#issuecomment-980435687
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to update `htslib` broke `python3Packages.pysam`. Attempt to update `python3Packages.pysam` broke `python3Packages.cnvkit`. I'm way out of my depth here. I'd suggest sorting update separately from ncurses compat.
