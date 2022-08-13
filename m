From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: Fix distutils import warning
Date: Sat, 13 Aug 2022 05:37:47 +0000
Message-ID: <179401.c1213749254@nixpkgs.nixlore.dev>
In-Reply-To: <179401@nixpkgs.nixlore.dev>
References: <179401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179401#issuecomment-1213749254
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this. Fixes the warning, batch works when tested as
```bash
$ sudo su
$ unset DISPLAY
$ autorandr --batch <profile_that_only_exits_for_user>
```
