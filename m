From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update some low-key fdo packages
Date: Sun, 01 May 2022 18:06:32 +0000
Message-ID: <171071.r958616638@nixpkgs.nixlore.dev>
In-Reply-To: <171071@nixpkgs.nixlore.dev>
References: <171071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171071#pullrequestreview-958616638
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs for everything look ok, as does the diff here. Minor nit on the commit message for `power-profiles-daemon`, wrong package name spelling (profile vs profiles).

`bolt` is once again failing for me on the atime tests despite the bail out that's in there tho. I'll try to look at that next week, not really in the mood/space to do so today.

```
Bail out! ERROR:../tests/test-common.c:1674:test_fs_touch_atime: assertion failed (ts == tp): (0 == 626648700)
stderr:
**
ERROR:../tests/test-common.c:1674:test_fs_touch_atime: assertion failed (ts == tp): (0 == 626648700)
```
