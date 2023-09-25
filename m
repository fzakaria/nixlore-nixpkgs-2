From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Mon, 25 Sep 2023 22:11:28 +0000
Message-ID: <251494.c1734534995@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#issuecomment-1734534995
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Janik-Haag, thanks for runnig the checks. Those help detect and correct breakage.

Though, I don't think those are necessary if building takes so much resources.

An option would be to request an hydra jobset but due to minimal breakage already fixed by Atemu I don't think that would be necessary either.
