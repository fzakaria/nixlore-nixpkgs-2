From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 16:50:19 +0000
Message-ID: <149487.c991709268@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991709268
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It needs some X-libs added, either via makeWrapper or patchelf

Sometime explicitly linking them with `NIX_CFLAGS_COMPILE="-lthelib"` also works
