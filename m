From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.10.1 -> unstable-2021-10-17
Date: Wed, 20 Oct 2021 17:19:35 +0000
Message-ID: <141976.c947872447@nixpkgs.nixlore.dev>
In-Reply-To: <141976@nixpkgs.nixlore.dev>
References: <141976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141976#issuecomment-947872447
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to patch them instead of updating to git version, just because updating stable to git doesn't worth it.

We should apply this patch and `substituteInPlace` the desktop file.
https://github.com/flameshot-org/flameshot/commit/7977cbb52c2d785abd0d85d9df5991e8f7cae441.patch
