From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Mon, 05 Jun 2023 05:20:16 +0000
Message-ID: <235990.c1576063026@nixpkgs.nixlore.dev>
In-Reply-To: <235990@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#issuecomment-1576063026
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no wait, it also affects linux packages since I fixed the propagation of `NIX_CFLAGS_LINK` and `nativeBuildInputs` in `pkgsStatic`, which affects linux as well as darwin. Well let me know if I should target staging with this instead, 100 <= x <= 500 packages is probably not too bad.
