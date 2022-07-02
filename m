From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: a52dec: workaround buils failure on darwin on -fno-common toolchains
Date: Sat, 02 Jul 2022 16:59:57 +0000
Message-ID: <179926.c1172928286@nixpkgs.nixlore.dev>
In-Reply-To: <179926@nixpkgs.nixlore.dev>
References: <179926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179926#issuecomment-1172928286
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah,  `Gaelan/no-common` now only provides `x86_64-linux` and `aarch64-darwin` binaries. It does not explain why `x86_64-linux` is rebuilt on ofborg from scratch. But at least explains `x86_64-darwin` rebuild.
