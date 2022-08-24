From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] w3m: 0.5.3+git20190105 -> 0.5.3+git20220429
Date: Wed, 24 Aug 2022 20:37:10 +0000
Message-ID: <188219.c1226286507@nixpkgs.nixlore.dev>
In-Reply-To: <188219@nixpkgs.nixlore.dev>
References: <188219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188219#issuecomment-1226286507
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe still need some work (w3m was REALLY outdated):

* Looks like `no-x11.patch` could be removed and switch to `--without-x` flag
```
2020-11-24  Tatsuya Kinoshita  <tats@debian.org>

[...]

	* config.h.dist, config.h.in, configure, configure.ac:
	Define X_DISPLAY_MISSING when configure --without-x for Imlib2.
	cf. https://github.com/NixOS/nixpkgs/commit/3cad8fba2958981307f94b865c2b970b95e10789
```
