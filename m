From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Sun, 24 Sep 2023 11:56:21 +0000
Message-ID: <251494.c1732554401@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#issuecomment-1732554401
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review`'s `wip` is a tad confusing. AFAIK it pertains to *uncommitted changes*. If you wanted to test a local revision such as a branch, you'd use `rev`. Note that you probably need to specify the target branch in this case using `-b`. In that case you wouldn't even need to rebase as it'd merge this old master state into the target branch anyways.
