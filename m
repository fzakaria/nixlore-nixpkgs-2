From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 3.3.1 -> 3.4.0
Date: Wed, 02 Mar 2022 18:18:35 +0000
Message-ID: <161292.c1057237220@nixpkgs.nixlore.dev>
In-Reply-To: <161292@nixpkgs.nixlore.dev>
References: <161292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161292#issuecomment-1057237220
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I just used `nixpkgs-review pr 161292` previously.

Now it just fails during the check phase.

---

Result of `nixpkgs-review pr 161292` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pgcli (python39Packages.pgcli)

  1 package built:

- python310Packages.pgcli

---
```session
=========== 2483 passed, 106 skipped, 1 xfailed, 1 xpassed in 19.85s ===========
Finished executing pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestcachePhase" }
pytestcachePhase
@nix { "action": "setPhase", "phase": "pytestRemoveBytecodePhase" }
pytestRemoveBytecodePhase
```
