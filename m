From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.libX11:_1.7.2_=E2=86=92_1.8.1?=
Date: Sun, 04 Sep 2022 15:04:07 +0000
Message-ID: <187454.r1095681415@nixpkgs.nixlore.dev>
In-Reply-To: <187454@nixpkgs.nixlore.dev>
References: <187454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187454#pullrequestreview-1095681415
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'll hope it will be OK.  As for that set of regressions elsewhere, I think we have that covered:
- we have glibc version which integrates pthreads already, working around the missing linkage https://gitlab.freedesktop.org/xorg/lib/libx11/-/issues/157#note_1500695
- our xfsettingsd already contains https://gitlab.xfce.org/xfce/xfce4-settings/-/commit/0875cfbafcd0cb9840253b517d05fb1ea1888f19

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
