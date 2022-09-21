From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Wed, 21 Sep 2022 23:23:47 +0000
Message-ID: <182618.c1254331047@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1254331047
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] chatty [fails to build](https://hydra.nixos.org/build/191797996/nixlog/1), needs libsoup 3 port to avoid runtime symbol clashes, [patch upstream](https://source.puri.sm/Librem5/chatty/-/issues/727), likely will not apply cc @dotlambda 
- [x] gnome-flashback fails https://gitlab.gnome.org/GNOME/gnome-flashback/-/issues/83
- [ ] tootle [fails](https://hydra.nixos.org/build/191767606/nixlog/1), cc @dtzWill
