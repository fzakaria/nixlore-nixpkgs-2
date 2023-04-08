From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: fix build with libxcrypt and use autoPatchelfHook
Date: Sat, 08 Apr 2023 14:55:38 +0000
Message-ID: <224539.c1500907470@nixpkgs.nixlore.dev>
In-Reply-To: <224539@nixpkgs.nixlore.dev>
References: <224539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224539#issuecomment-1500907470
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was about to open an issue before I found this PR.

For anyone having this issue, currently you can also install [libxcrypt-legacy](https://search.nixos.org/packages?channel=unstable&show=libxcrypt-legacy&from=0&size=50&sort=relevance&type=packages&query=libxcrypt) from the unstable branch and run resilio `LD_PRELOAD=$HOME/.nix-profile/lib/libcrypt.so.1 rslsync`.
