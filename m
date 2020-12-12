From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sat, 12 Dec 2020 17:29:13 +0000
Message-ID: <97145.c743787958@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-743787958
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Using `linuxPackages_latest` makes zstd work a charm; I think I might remove the test all the same, to avoid confusion. Adding `-l` to lz4 does make it boot successfully, so I'll add it to the default args for lz4, but the appended secrets don't seem to take effect at all so the test still doesn't pass. Any more ideas?
