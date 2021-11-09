From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_GNOME_Updates_(Mainly_41.0_=E2=86=92_41.1)?=
Date: Tue, 09 Nov 2021 16:11:52 +0000
Message-ID: <145211.c964300835@nixpkgs.nixlore.dev>
In-Reply-To: <145211@nixpkgs.nixlore.dev>
References: <145211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145211#issuecomment-964300835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, changes look good. Though VTE upgrade reportedly breaks aarch64 so it was reverted https://github.com/NixOS/nixpkgs/pull/142941. It might be also useful to merge the stuff that does not cause mass rebuilds to master so that it can still make it into 21.11 (or we might need someone to backport it).
