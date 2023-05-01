From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Mon, 01 May 2023 10:55:28 +0000
Message-ID: <228714.c1529571201@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1529571201
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that input, this suggestion also adds chinese locales, bringing the skipped tests down to 9 (skipped by default because they are expensive).

The only things that could be worth fixing are:
- `pcre-ascii-digits: skipped test: PCRE 10.42 and older lack PCRE2_EXTRA_ASCII_BSD` (10.42 is the latest so this is probably fixed when the PCRE2 people release a new version)
- `sjis-mb: skipped test: SJIS locale not found`
