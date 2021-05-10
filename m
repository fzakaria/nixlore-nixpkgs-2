From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mangohud:_0.4.1_=E2=86=92_0.6.1?=
Date: Mon, 10 May 2021 19:35:25 +0000
Message-ID: <122465.c837208486@nixpkgs.nixlore.dev>
In-Reply-To: <122465@nixpkgs.nixlore.dev>
References: <122465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122465#issuecomment-837208486
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for all the force-pushes. I was trying to reduce the amount of patching required to hardcode the dependencies, and my original approach with `/usr/bin/env` had some problems.

It should be much easier to maintain `hardcode-dependencies.patch` now that I'm hardcoding the binaries through `PATH`.
