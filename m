From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: fix CVE-2018-21232
Date: Fri, 26 Feb 2021 19:51:36 +0000
Message-ID: <114391.c786859913@nixpkgs.nixlore.dev>
In-Reply-To: <114391@nixpkgs.nixlore.dev>
References: <114391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114391#issuecomment-786859913
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thank you for your comment!
Actually yes, I gathered the necessary commits and all commits can be applied to 1.3 without modification.
fetchpatch'ing them as `CVE-2018-21232-part1.patch`, `CVE-2018-21232-part2.patch` may work without triggering false positives in vulnerability roundup. Is it correct? @ckauhaus
