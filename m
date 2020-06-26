From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.capturer: 2.4 -> 3.0
Date: Fri, 26 Jun 2020 03:19:54 +0000
Message-ID: <91330.r437989343@nixpkgs.nixlore.dev>
In-Reply-To: <91330@nixpkgs.nixlore.dev>
References: <91330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91330#pullrequestreview-437989343
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91330
9 packages failed to build:
executor python27Packages.executor python27Packages.rotate-backups python27Packages.update-dotdee python37Packages.executor python37Packages.rotate-backups python37Packages.update-dotdee rotate-backups update-dotdee

9 packages built:
coloredlogs python27Packages.capturer python27Packages.coloredlogs python27Packages.property-manager python37Packages.capturer python37Packages.coloredlogs python37Packages.property-manager python38Packages.capturer python38Packages.property-manager
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
