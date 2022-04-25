From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"webkitgtk:_2.34.6_=E2=86=92_2.36.0"?=
Date: Mon, 25 Apr 2022 07:06:33 +0000
Message-ID: <170070.c1108154646@nixpkgs.nixlore.dev>
In-Reply-To: <170070@nixpkgs.nixlore.dev>
References: <170070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170070#issuecomment-1108154646
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't break stuff on the stable branch, and I doubt gnucash's usage of webkitgtk as a renderer is very security-critical.

The hardware is nvidia btw, not exactly an obscure platform that we can just break.
