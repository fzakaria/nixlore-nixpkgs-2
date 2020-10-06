From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: firefox-78.3.0esr: 17 advisories [8.8]
Date: Tue, 06 Oct 2020 22:28:00 +0000
Message-ID: <99757.c704586503@nixpkgs.nixlore.dev>
In-Reply-To: <99757@nixpkgs.nixlore.dev>
References: <99757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99757#issuecomment-704586503
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the CVE database is not entirely correct for these entries.

[MFSA202-38](https://www.mozilla.org/en-US/security/advisories/mfsa2020-38/) fixed these in 78.2.0esr:
- CVE-2020-15663: Downgrade attack on the Mozilla Maintenance Service could have resulted in escalation of privilege
- CVE-2020-15664: Attacker-induced prompt for extension installation
- CVE-2020-15670: Memory safety bugs fixed in Firefox 80 and Firefox ESR 78.2

I'll mark these as done above as they seem to be false-positives.
