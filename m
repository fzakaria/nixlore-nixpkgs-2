From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport perf build fix to release-22.11
Date: Wed, 31 May 2023 18:26:59 +0000
Message-ID: <235044.r1453898184@nixpkgs.nixlore.dev>
In-Reply-To: <235044@nixpkgs.nixlore.dev>
References: <235044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235044#pullrequestreview-1453898184
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the error
```
sh: pmu-events/metric_test.py: /usr/bin/env: bad interpreter: No such file or directory
make[3]: *** [pmu-events/Build:32: pmu-events/metric_test.log] Error 1
make[3]: *** Deleting file 'pmu-events/metric_test.log'
```
for me.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
