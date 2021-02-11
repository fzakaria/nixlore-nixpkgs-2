From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_json-glib:_1.4.4_=E2=86=92_1.6.2?=
Date: Thu, 11 Feb 2021 00:47:11 +0000
Message-ID: <112686.c777138951@nixpkgs.nixlore.dev>
In-Reply-To: <112686@nixpkgs.nixlore.dev>
References: <112686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112686#issuecomment-777138951
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fix Clang 11 builds, including `aarch64-darwin` in #105026. Courtesy of this commit upstream:

* https://github.com/GNOME/json-glib/commit/8c5fabe962b7337066dac7a697d23fce257a5d64
