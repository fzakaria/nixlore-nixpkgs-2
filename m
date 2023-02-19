From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] python310Packages: Normalize attribute names, pnames, dirnames
Date: Sun, 19 Feb 2023 20:43:14 +0000
Message-ID: <217217.c1436088377@nixpkgs.nixlore.dev>
In-Reply-To: <217217@nixpkgs.nixlore.dev>
References: <217217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217217#issuecomment-1436088377
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something weird is going on with the merge base here. For me this branch is based on top of b3557e8e31e, the current HEAD of staging.

```
$ git log --oneline
c6b6c61f6cf (HEAD -> normalize-python-attrs, mweinelt/normalize-python-attrs) python310Packages.yapsi: Normalize attribute & pname
ed1584bce2e python310Packages.xlsxwriter: Normalize attribute & dirname
07f83b18154 python310Packages.wsme: Normalize attribute, pname, dirname
1ab877c49e4 python310Packages.theano: Normalize attribute, pname, dirname
daf490f1f9b python310Packages.rtree: Normalize attribute and dirname
4b57008582a python310Packages.quandl: Normalize attribute name
32b2d24df44 python310Packages.pyro5: Normalize attribute name
d0f1db1efd4 python310Packages.pyro4: Normalize attribute name
dd0c18a4247 python310Packages.pyvirtualdisplay: Normalize attribute, pname, dirname
5b8f20d115b python310Packages.pystemmer: Normalize attribute & pname
5214e64a288 python310Packages.pyrss2gen: Normalize attribute & pname
9a18b57a3b9 python310Packages.pymvglive: Normalize attribute & pname
0f7b057fa35 python310Packages.pylti: Normalize attribute and pname
574ec98796b python310Packages.pygithub: Normalize attribute, pname, dirname
0deebc3b247 python310Packages.pychromecast: Normalize attribute name
8a20c5e473a python310Packages.pweave: Normalize attribute & pname
d1fb8a3019b python310Packages.pmw: Normalize attribute, pname, dirname
743ad736bb1 python310Packages.nuitka: Normalize attribute & pname
02c76246183 python310Packages.nikola: Normalize attribute, pname, dirname
9e7f9a402b3 python310Packages.mako: Normalize attribute, pname, dirname
0981423ea1a python310Packages.mdp: Normalize attribute and pname
52d58e509a2 python310Packages.logbook: Normalize attribute, pname, dirname
acfd6f7704f python310Packages.kajiki: Normalize attribute name
ee9b576f25a python310Packages.jaydebapi: Normalize attribute, pname, dirname
5b1bb7e42ac python310Packages.jpype1: Normalize attribute, pname, dirname
2489cd9c266 python310Packages.htseq: Normalize attribute, pname, dirname
b03e5a85b23 python310Packages.geoip: Normalize attribute, pname, dirname
985f638488d python310Packages.formencode: Normalize attribute, pname and dirname
80192e201a7 python310Packages.fabric: Normalize attribute name and dirname
6325bb10198 python310Packages.easyprocess: Normalize attribute and pname
225dbad50b6 python310Packages.commonmark: Normalize attribute name
0b0d92d893f python310Packages.colanderalchemy: Normalize attribute and pname
34ff0bd1b5d python310Packages.blinkstick: Normalize attribute name and pname
7a2ddfb354d python310Packages.btrees: Normalize attribute name
eb813a6203f python310Packages.apscheduler: Normalize attribute, pname and location
b3557e8e31e (origin/staging) Merge staging-next into staging
```
