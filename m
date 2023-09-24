From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Sun, 24 Sep 2023 13:17:08 +0000
Message-ID: <251494.c1732568642@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#issuecomment-1732568642
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it tests by merging to target branch and you use `staging` for that, it's a bit of a moving target and you'll "lose" what you've built quickly.  But from what you write it sounds OK to merge to `staging` anyway, after the mentioned fix &ndash; and some of the rest can be improved during `staging-next` phase (and some may even remain unfixed; that's normal).
