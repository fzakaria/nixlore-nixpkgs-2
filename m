From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_GNOME:_41.2_=E2=86=92_41.3?=
Date: Sun, 30 Jan 2022 07:18:40 +0000
Message-ID: <157350.c1025086329@nixpkgs.nixlore.dev>
In-Reply-To: <157350@nixpkgs.nixlore.dev>
References: <157350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157350#issuecomment-1025086329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the rebuild are actually just python packages via `mathplotlib` [depending on `fonttools`](https://github.com/matplotlib/matplotlib/blob/b2422b02f8ca12ad51344f262593597b79ea9f9b/doc/users/explain/fonts.rst#L53)
