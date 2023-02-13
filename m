From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 18:39:08 +0000
Message-ID: <216142.c1428464483@nixpkgs.nixlore.dev>
In-Reply-To: <216142@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#issuecomment-1428464483
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On mac it gives this error `autoPatchelf: command not found`. This would fix it, just move the autoPatchelf sections into an isLinux section (I had originally put up a PR that did this, but IIRC someone preferred not having "if isLinux" logic in the script, not sure why).

https://github.com/NixOS/nixpkgs/pull/216205/commits/efe92152fc2ea401a801ef4d54d8d5f3e805d5b0
