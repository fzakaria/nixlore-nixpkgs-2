From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: resolve/uniq symlinks before stripping
Date: Mon, 31 Jul 2023 21:30:31 +0000
Message-ID: <246164.c1659191324@nixpkgs.nixlore.dev>
In-Reply-To: <246164@nixpkgs.nixlore.dev>
References: <246164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246164#issuecomment-1659191324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case of `gcc` `libgcc.a` was stripped multiple times in parallel and produces corrupted archive.

Wow, nice find.
