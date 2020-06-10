From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/users-groups:_Use_user_name_not_attribute?= =?utf-8?q?_name_for_/etc/profiles/=E2=80=A6?=
Date: Wed, 10 Jun 2020 10:19:52 +0000
Message-ID: <89951.c641906699@nixpkgs.nixlore.dev>
In-Reply-To: <89951@nixpkgs.nixlore.dev>
References: <89951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89951#issuecomment-641906699
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's the string name, which by default is the same as the attribute name [1] so it doesn't matter in most circumstances, except I have a weird setup where on my work machine my username has a different name to my home setup, so here the attribute name is `default-user`, and I use `config.users.users.default-user.name` and `config.users.users.default-user.home` in bits of the config

[1]
https://github.com/NixOS/nixpkgs/blob/4f67c0cc6c6e5e6d2a40a55a0f8465b1a567aab8/nixos/modules/config/users-groups.nix#L263
