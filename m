From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: firefox-78.3.0esr: 17 advisories [8.8]
Date: Tue, 06 Oct 2020 22:29:49 +0000
Message-ID: <99757.c704587133@nixpkgs.nixlore.dev>
In-Reply-To: <99757@nixpkgs.nixlore.dev>
References: <99757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99757#issuecomment-704587133
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the CVE database is not entirely correct for these entries.

[MFSA202-43](https://www.mozilla.org/en-US/security/advisories/mfsa2020-43/) fixed these in 78.3.0esr:
- CVE-2020-15677: Download origin spoofing via redirect
- CVE-2020-15676: XSS when pasting attacker-controlled data into a contenteditable element
- CVE-2020-15678: When recursing through layers while scrolling, an iterator may have become invalid, resulting in a potential use-after-free scenario
- CVE-2020-15673: Memory safety bugs fixed in Firefox 81 and Firefox ESR 78.3

I'll mark these as done above as they seem to be false-positives.
