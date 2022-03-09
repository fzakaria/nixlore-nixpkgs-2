From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 3.4.1 -> 3.5.0
Date: Wed, 09 Mar 2022 23:38:18 +0000
Message-ID: <163486.c1063488036@nixpkgs.nixlore.dev>
In-Reply-To: <163486@nixpkgs.nixlore.dev>
References: <163486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163486#issuecomment-1063488036
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163486` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python310Packages.buildbot
- python310Packages.buildbot-full
- python310Packages.buildbot-ui

  17 packages built:

- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- buildbot-worker (python39Packages.buildbot-worker)
- python310Packages.buildbot-pkg
- python310Packages.buildbot-plugins.console-view
- python310Packages.buildbot-plugins.grid-view
- python310Packages.buildbot-plugins.waterfall-view
- python310Packages.buildbot-plugins.wsgi-dashboards
- python310Packages.buildbot-plugins.www
- python310Packages.buildbot-worker
- python39Packages.buildbot-pkg
- python39Packages.buildbot-plugins.console-view
- python39Packages.buildbot-plugins.grid-view
- python39Packages.buildbot-plugins.waterfall-view
- python39Packages.buildbot-plugins.wsgi-dashboards
- python39Packages.buildbot-plugins.www

Could you please check why some of the Packages for Python 3.10 are failing?
