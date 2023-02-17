From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.3 -> 1.7.4
Date: Fri, 17 Feb 2023 21:13:30 +0000
Message-ID: <216795.c1435274228@nixpkgs.nixlore.dev>
In-Reply-To: <216795@nixpkgs.nixlore.dev>
References: <216795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216795#issuecomment-1435274228
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I have an aarch64-darwin and it built just fine for me. All I did was update the commit hash. Looks like OfBorg's build is failing in the test phase. Is there anything special about the aarch64-darwin build environment that I should be aware of? In the detailed log, I see:

```
...
[  FAILED  ] ThreadGroup.TimerThread
[  FAILED  ] ThreadGroup.TimerThreadSimple
 2 FAILED TESTS
```
@trivialfis
