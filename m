From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnumake:_move_$out/include/gnumake.h_to_dev_out?= =?utf-8?q?put,_remove_default_in=E2=80=A6?=
Date: Thu, 28 Apr 2022 15:18:47 +0000
Message-ID: <170712.c1112337810@nixpkgs.nixlore.dev>
In-Reply-To: <170712@nixpkgs.nixlore.dev>
References: <170712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170712#issuecomment-1112337810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are not to many users references of it https://cs.github.com/?scopeName=All+repos&scope=&q=%22%23include+%5C%22gnumake.h%5C%22%22

Notable ones which I may test later are:
- remake
- qmake
- https://github.com/LibreOffice/gnu-make-lo

If those do not break it should be safe to merge this.
