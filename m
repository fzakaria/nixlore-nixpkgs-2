From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.7.0 -> 2.8.0
Date: Thu, 04 Jun 2020 23:01:19 +0000
Message-ID: <89504.r424891583@nixpkgs.nixlore.dev>
In-Reply-To: <89504@nixpkgs.nixlore.dev>
References: <89504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89504#pullrequestreview-424891583
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/89504
7 packages failed to build:
buildbot buildbot-full buildbot-ui python27Packages.buildbot-worker python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui

14 packages built:
buildbot-worker python37Packages.buildbot-pkg python37Packages.buildbot-plugins.console-view python37Packages.buildbot-plugins.grid-view python37Packages.buildbot-plugins.waterfall-view python37Packages.buildbot-plugins.wsgi-dashboards python37Packages.buildbot-plugins.www python38Packages.buildbot-pkg python38Packages.buildbot-plugins.console-view python38Packages.buildbot-plugins.grid-view python38Packages.buildbot-plugins.waterfall-view python38Packages.buildbot-plugins.wsgi-dashboards python38Packages.buildbot-plugins.www python38Packages.buildbot-worker
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
