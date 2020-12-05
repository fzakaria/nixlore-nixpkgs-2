From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildbot: 2.8.4-> 2.9.2
Date: Sat, 05 Dec 2020 09:55:45 +0000
Message-ID: <105935.c739154516@nixpkgs.nixlore.dev>
In-Reply-To: <105935@nixpkgs.nixlore.dev>
References: <105935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105935#issuecomment-739154516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105935` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui

  30 packages built:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- buildbot-worker (python38Packages.buildbot-worker)
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-pkg
- python37Packages.buildbot-plugins.console-view
- python37Packages.buildbot-plugins.grid-view
- python37Packages.buildbot-plugins.waterfall-view
- python37Packages.buildbot-plugins.wsgi-dashboards
- python37Packages.buildbot-plugins.www
- python37Packages.buildbot-ui
- python37Packages.buildbot-worker
- python37Packages.pypugjs
- python38Packages.buildbot-pkg
- python38Packages.buildbot-plugins.console-view
- python38Packages.buildbot-plugins.grid-view
- python38Packages.buildbot-plugins.waterfall-view
- python38Packages.buildbot-plugins.wsgi-dashboards
- python38Packages.buildbot-plugins.www
- python38Packages.pypugjs
- python39Packages.buildbot-pkg
- python39Packages.buildbot-plugins.console-view
- python39Packages.buildbot-plugins.grid-view
- python39Packages.buildbot-plugins.waterfall-view
- python39Packages.buildbot-plugins.wsgi-dashboards
- python39Packages.buildbot-plugins.www
- python39Packages.buildbot-worker
- python39Packages.pypugjs

Python3.9 failures are due to boto failure.

Please disable tests and do pythonImportsCheck.
```
python38Packages.buildbot-pkg.log                                                                                                                                                           107:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python37Packages.buildbot-pkg.log                                                                                                                                                           107:Ran 0 tests in 0.000s                                                                                                                                                                                                                                                                                                                                                               python39Packages.buildbot-pkg.log                                                                                                                                                           107:Ran 0 tests in 0.000s
```
