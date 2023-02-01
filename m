From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_build-support/cc-wrapper:_revert_"pass_in_non-e?= =?utf-8?q?xistent_--sysroot=3D_to_=E2=80=A6?=
Date: Wed, 01 Feb 2023 07:33:34 +0000
Message-ID: <213185.c1411587895@nixpkgs.nixlore.dev>
In-Reply-To: <213185@nixpkgs.nixlore.dev>
References: <213185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213185#issuecomment-1411587895
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the change does not hurt if we are to allow any other value or `--sysroot=` and still expect gcc libraries to be found. I'm also fine with reverting it. But the comment could be better in any case, yes.
