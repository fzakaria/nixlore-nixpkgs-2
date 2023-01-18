From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.8-staging-2022-12-01_=E2=86=92?= =?utf-8?q?_2.1.8-staging-2023-01-10?=
Date: Wed, 18 Jan 2023 23:04:49 +0000
Message-ID: <207424.c1396210106@nixpkgs.nixlore.dev>
In-Reply-To: <207424@nixpkgs.nixlore.dev>
References: <207424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207424#issuecomment-1396210106
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if anyone wants to be 100% sure it won't break they can probably wait for zfs to be updated to the commit that has the META change.

In the meanwhile I'll just use the `nixpkgs.config.allowBroken` setting as I'm pretty sure by now that it supports 6.1
