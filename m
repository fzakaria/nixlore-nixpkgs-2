From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 16:12:03 +0000
Message-ID: <201859.c1329361984@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1329361984
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to add some discussion about this point: would this really be that difficult? It seems Python 2.7 had 2 high/critical CVEs per year, so this doesn't look that bad.

Security is more of a "had 2 publically known high/critical CVEs per year" and the patches might stop coming in from ActiveState (even if they have had paid support those paying would probably move on by some point)

Python 2 EOL was announced circa 2008 ( 14-15 years ago) as 2015 (7-8 years ago) and extended circa 2014 to 2020-01-01. (2-3 years ago)

As less people use it and less maintenance time is dedicated (even less resources dedicated to security evaluations) unknown issues might remain. Also, while python27 was patched a lot of python2 libs also have known issues and even by activestate account have no patches available. ( https://www.activestate.com/products/python/python-2-end-of-life-security-updates/ ) For example:

- https://nvd.nist.gov/vuln/detail/CVE-2021-43818 (Fix pending)
- https://nvd.nist.gov/vuln/detail/CVE-2021-20270 (Fix in progress)
