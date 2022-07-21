From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sbcl=5F2=5F1=5F10,_sbcl=5F2=5F1=5F11:_fix_build?= =?utf-8?q?_on_arm64-darwin_(-fno-common_fall=E2=80=A6?=
Date: Thu, 21 Jul 2022 21:23:16 +0000
Message-ID: <182377.c1191948433@nixpkgs.nixlore.dev>
In-Reply-To: <182377@nixpkgs.nixlore.dev>
References: <182377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182377#issuecomment-1191948433
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, some of failures are in `master` already. Trying `staging-next` regressions only:

@ofborg build sbcl_2_1_2 sbcl_2_1_9 sbcl_2_1_10 sbcl_2_1_11
