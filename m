From: "ValdikSS" <ValdikSS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sat, 28 Jan 2023 20:14:12 +0000
Message-ID: <211548.c1407477264@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1407477264
X-GitHub-Login: ValdikSS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recorded perf kernel events with symbols. It seems that the slow path is compact_zone→migrate_pages.
[bug.tar.gz](https://github.com/NixOS/nixpkgs/files/10528168/bug.tar.gz)

@alois31, could you please file a bug in kernel bugzilla, as I assume you have more experience with such kind of bugs?
