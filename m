From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Thu, 17 Feb 2022 01:26:46 +0000
Message-ID: <160343.c1042476637@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1042476637
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the changelogs and added to-do tasks for https://github.com/NixOS/nixpkgs/projects/44
Notably, librest, gnome-desktop and libgnome-games, and possibly libgweather will probably require retaining the old version for now. `gnome-bluetooth` probably is not worth it since it is only used by blueberry cinnamon and they might drop it https://github.com/linuxmint/blueberry/issues/123 (cc @mkg20001).
