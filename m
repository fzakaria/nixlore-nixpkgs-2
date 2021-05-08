From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomysql: fix dependency on PyMySQL
Date: Sat, 08 May 2021 00:24:33 +0000
Message-ID: <122126.r654934027@nixpkgs.nixlore.dev>
In-Reply-To: <122126@nixpkgs.nixlore.dev>
References: <122126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122126#pullrequestreview-654934027
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/122126

2 packages failed to build:
python38Packages.fastapi python39Packages.fastapi

10 packages built:
python38Packages.aiomysql python38Packages.databases python38Packages.orm python38Packages.slack-sdk python38Packages.starlette python39Packages.aiomysql python39Packages.databases python39Packages.orm python39Packages.slack-sdk python39Packages.starlette
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
