From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_libgudev:_237_=E2=86=92_238?=
Date: Sat, 08 Jul 2023 21:57:13 +0000
Message-ID: <241939.c1627526263@nixpkgs.nixlore.dev>
In-Reply-To: <241939@nixpkgs.nixlore.dev>
References: <241939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241939#issuecomment-1627526263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the [upstream issue](https://gitlab.gnome.org/GNOME/libgudev/-/issues/9), it is a clash between system and steam-runtime libgudev. Our `steam-run` does not appear to contain `libgudev` so I guess we are fine.
