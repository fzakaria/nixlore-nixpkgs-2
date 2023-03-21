From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 16:58:07 +0000
Message-ID: <221547.c1478256699@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1478256699
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it passes on 7.2.0:
> 
> ```
> 257/614 qemu:qtest+qtest-arm / qtest-arm/npcm7xx_watchdog_timer-test                       OK                 7.22s   15 subtests passedssed```
> ```

Okay, that sounds like something we should figure out before the release then, and report upstream if it's not our problem.  Do you have the time to do a bisect?
