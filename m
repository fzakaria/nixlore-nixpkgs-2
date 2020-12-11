From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.black: fix broken dependency
Date: Fri, 11 Dec 2020 14:47:51 +0000
Message-ID: <106622.r550161731@nixpkgs.nixlore.dev>
In-Reply-To: <106622@nixpkgs.nixlore.dev>
References: <106622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106622#pullrequestreview-550161731
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds cleanly locally:

```
nix-build -A python36Packages.black
...
========== 143 passed, 4 deselected, 3 xfailed, 13 warnings in 37.63s ==========
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/mvdcj0vrj1xp89ndqyjyzd05zc5brd0g-python3.6-black-20.8b1

[nix-shell:~/.cache/nixpkgs-review/pr-106622/nixpkgs]$
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
