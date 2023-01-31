From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_build-support/cc-wrapper:_revert_"pass_in_non-e?= =?utf-8?q?xistent_--sysroot=3D_to_=E2=80=A6?=
Date: Tue, 31 Jan 2023 08:00:52 +0000
Message-ID: <213185.c1409923159@nixpkgs.nixlore.dev>
In-Reply-To: <213185@nixpkgs.nixlore.dev>
References: <213185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213185#issuecomment-1409923159
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` started accumulating a bunch of failures caused by the blanket `--sysroot=` as you might have noticed in series of the reverts. To prevent further data I merged it faster into `staging`. Original change certainly did more than originally intended.
