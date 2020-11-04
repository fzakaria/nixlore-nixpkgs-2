From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 95: firefox-78.3.1esr: 23 advisories [8.8]
Date: Wed, 04 Nov 2020 11:22:37 +0000
Message-ID: <101152.c721674953@nixpkgs.nixlore.dev>
In-Reply-To: <101152@nixpkgs.nixlore.dev>
References: <101152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101152#issuecomment-721674953
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To stick with this example: There are two problems at once. First, vulnix' matching code is currently not able to handle product variants. I'm currently working on a new matching engine. Second, NIST's data tends to be inconsistent in some cases. For example, CVE-2020-15656 marks plain Firefox versions below 79.0 as affected, but 78.1 is not listed in the CPE dictionary at all. This is a data quality issue. @andir Do you know of a better source for CVEs than NIST?
