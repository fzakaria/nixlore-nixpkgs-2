From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Thu, 23 Mar 2023 02:43:50 +0000
Message-ID: <222374.c1480518464@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374#issuecomment-1480518464
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, reading the Xfce commit explains it. Presumably some of the functions in the loop modify the actions list: https://gitlab.xfce.org/xfce/xfce4-session/-/commit/321ca64377eb8ddf5572f260e78f119c9e87dd8b
