From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.4_=E2=86=92_4.4.1?=
Date: Sat, 11 Sep 2021 18:41:29 +0000
Message-ID: <137387.c917454533@nixpkgs.nixlore.dev>
In-Reply-To: <137387@nixpkgs.nixlore.dev>
References: <137387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137387#issuecomment-917454533
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin test failures are all because upstream lets HOST_OS_APPLE imply xcode and bsd coreutils syntax, but we use ordinary clang and gnu coreutils. It's easy to patch them but brittle so I was just going to stick with disabling them unless upstream refines that logic.
