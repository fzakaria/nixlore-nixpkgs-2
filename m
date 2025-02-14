From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_smartmontools:_7.3_=E2=86=92_7.4?=
Date: Fri, 14 Feb 2025 12:41:31 +0000
Message-ID: <257346.c2659240602@nixpkgs.nixlore.dev>
In-Reply-To: <257346@nixpkgs.nixlore.dev>
References: <257346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257346#issuecomment-2659240602
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unsure about the driveDB lines, would prefer to wait for a maintainer.
> 
> https://sourceforge.net/p/smartmontools/code/HEAD/tree/branches/ doesn't have anything newer than `RELEASE_7_3_DRIVEDB` (like a 7.4 version), but there are new revs. So maybe we could/should do `dbrev = "5388";` -> `dbrev = "5554";` (untested).

Drive database is finally updated: https://github.com/NixOS/nixpkgs/pull/381215
