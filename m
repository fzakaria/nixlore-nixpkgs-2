From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"webkitgtk:_2.34.6_=E2=86=92_2.36.0"?=
Date: Sat, 14 May 2022 06:58:34 +0000
Message-ID: <170070.c1126658023@nixpkgs.nixlore.dev>
In-Reply-To: <170070@nixpkgs.nixlore.dev>
References: <170070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170070#issuecomment-1126658023
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately webkitgtk 2.36.1 does not fix the problem. However, the `WEBKIT_DISABLE_COMPOSITING_MODE=1` workaround does work, so I'll use that.
