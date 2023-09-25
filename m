From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Rio_0.0.19_=E2=86=92_0.0.27?=
Date: Mon, 25 Sep 2023 21:13:32 +0000
Message-ID: <257334.c1734471292@nixpkgs.nixlore.dev>
In-Reply-To: <257334@nixpkgs.nixlore.dev>
References: <257334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257334#issuecomment-1734471292
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 > error: package `copa v0.0.20 (/build/source/copa)` cannot be built because it requires rustc 1.72.1 or newer, while the currently active rustc version is 1.72.0
```

Seems one of the dependence of `rio` depends on `rustc 1.72.1` which not entered master yet (see https://nixpk.gs/pr-tracker.html?pr=256310). I'll handle this once it gets ready.
