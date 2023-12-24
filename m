From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Sun, 24 Dec 2023 10:47:56 +0000
Message-ID: <121293.c1868487508@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-1868487508
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `touch`, `cp`, etc. followed by `chmod` leaves an opportunity to leak secrets as explained in #121288. `install -m` does the same, but in one command. Use `umask` instead.

Thank you so much for going through all the potentially-affected services  <3

> * [ ]  `nixos/modules/config/swap.nix` (@nbraud @tokudan @roberth)

Did you mean to tag someone else?  I did the PR for wpa_supplicant some time ago, but didn't poke `swap.nix`

P.S.: Speaking of which, #275312 (backporting the wpa_supplicant fix) is needing a review  ;3
