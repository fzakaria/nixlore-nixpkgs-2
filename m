From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tracy:_0.7_=E2=86=92_0.7.1?=
Date: Mon, 31 Aug 2020 18:46:21 +0000
Message-ID: <96416.c683961030@nixpkgs.nixlore.dev>
In-Reply-To: <96416@nixpkgs.nixlore.dev>
References: <96416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96416#issuecomment-683961030
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This at least builds on macos (10.14) for me now (previously didn't), but doesn't run:

```
dyld: Library not loaded: libcapstone.4.dylib
  Referenced from: /Users/xxx/.cache/nixpkgs-review/pr-96416/results/tracy/bin/Tracy
  Reason: image not found
Abort trap: 6
```

Guess it's an improvement though.
