From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: 0.2-e4675e3 -> 0.2-7089565
Date: Sun, 19 Mar 2023 12:35:32 +0000
Message-ID: <219337.c1475240799@nixpkgs.nixlore.dev>
In-Reply-To: <219337@nixpkgs.nixlore.dev>
References: <219337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219337#issuecomment-1475240799
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of this PR. I've found it due to the fact the old version in nixpkgs does not [propagate store patch signatures](https://github.com/edolstra/nix-serve/blob/3b6d30016d910a43e0e16f94170440a3e0b8fa8d/nix-serve.psgi#L46). It only supports on-the-fly signing with `$NIX_SECRET_KEY_FILE`.
