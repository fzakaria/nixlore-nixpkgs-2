From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.1.0 -> 1.2.0
Date: Tue, 06 Apr 2021 07:58:14 +0000
Message-ID: <115305.c813913848@nixpkgs.nixlore.dev>
In-Reply-To: <115305@nixpkgs.nixlore.dev>
References: <115305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115305#issuecomment-813913848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115305` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- python38Packages.weasyprint: log was empty
- xml2rfc: log was empty
- sourcehut.metasrht: log was empty

  1 package failed to build and are new build failure:

- (python38Packages.xml2rfc): log was empty

14 packages built:

- mirage-im
- python38Packages.cairocffi
- python38Packages.cairosvg
- python38Packages.graphite-web
- python38Packages.graphite_api
- python38Packages.influxgraph
- python38Packages.pygal
- python39Packages.cairocffi
- python39Packages.cairosvg
- python39Packages.graphite-web
- python39Packages.graphite_api
- python39Packages.influxgraph
- python39Packages.pygal
- qtile

----

python38Packages.xml2rfc evntually core dumps:
```
       > ............................................................/nix/store/zqycq4ajl75ardhhiixndn9wkprxbhl6-stdenv-linux/setup: line 1310:   308 Trace/breakpoint trap
(core dumped) pytest -k 'not test_font_stretch'
```
--- also broken on the latest hydra eval, so unrelated.
