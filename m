From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Sun, 24 Sep 2023 09:21:21 +0000
Message-ID: <251494.c1732528890@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#issuecomment-1732528890
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, that's not it. Freerdp for example builds just fine on 5b5a68c21701d6b57cded6add3d0f22b31693fbb. As mentioned, the error is related to libav. Putting in ffmpeg_5 fixes it. (I would have pushed the fix but I'm not allowed to push to @fabianhjr's branch.)
