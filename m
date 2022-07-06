From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bada-bib: 0.6.2 -> 0.7.2
Date: Wed, 06 Jul 2022 10:17:22 +0000
Message-ID: <180296.r1029851930@nixpkgs.nixlore.dev>
In-Reply-To: <180296@nixpkgs.nixlore.dev>
References: <180296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180296#pullrequestreview-1029851930
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't seem to work:
```
[nix-shell:~/.cache/nixpkgs-review/pr-180296]$ ./results/bada-bib/bin/badabib --help
Traceback (most recent call last):
  File "/nix/store/5i15798lyqxn49spryydaa67jmrzpq8s-bada-bib-0.7.2/bin/.badabib-wrapped", line 39, in <module>
    from badabib import application
  File "/nix/store/5i15798lyqxn49spryydaa67jmrzpq8s-bada-bib-0.7.2/share/badabib/badabib/application.py", line 19, in <module>
    gi.require_version("Adw", "1")
  File "/nix/store/qbmb43cd3g4h3ijchrswf23mi40h2fxa-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Adw not available
```
