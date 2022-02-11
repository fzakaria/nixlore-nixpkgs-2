From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf213: remove xz from inputs
Date: Fri, 11 Feb 2022 10:42:21 +0000
Message-ID: <159200.c1036072261@nixpkgs.nixlore.dev>
In-Reply-To: <159200@nixpkgs.nixlore.dev>
References: <159200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159200#issuecomment-1036072261
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes from this commit using `lzma` to unpack source tarball:
https://github.com/NixOS/nixpkgs/commit/f87ad9b6630a61bb56da622cf8b39bd4bbbc2642

Later on it was just moved to nativeBuildInputs then renamed to `xz`.

cc @siraben
