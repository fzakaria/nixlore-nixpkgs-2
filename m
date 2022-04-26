From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"webkitgtk:_2.34.6_=E2=86=92_2.36.0"?=
Date: Tue, 26 Apr 2022 17:21:27 +0000
Message-ID: <170070.c1110057603@nixpkgs.nixlore.dev>
In-Reply-To: <170070@nixpkgs.nixlore.dev>
References: <170070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170070#issuecomment-1110057603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if gnucash is the one of the exceptions, we should probably avoid doing system wide changes and just wrap the affected applications with  `WEBKIT_DISABLE_COMPOSITING_MODE=1` before running
