From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"webkitgtk:_2.34.6_=E2=86=92_2.36.0"?=
Date: Sun, 24 Apr 2022 14:50:39 +0000
Message-ID: <170070.c1107856639@nixpkgs.nixlore.dev>
In-Reply-To: <170070@nixpkgs.nixlore.dev>
References: <170070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170070#issuecomment-1107856639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot revert since the update is security critical (fixes some CVEs). As a workaround, you can set `WEBKIT_DISABLE_COMPOSITING_MODE=1` environment variable to disable hardware accelerated compositing on the platforms that are buggy.
