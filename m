From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 17:07:43 +0000
Message-ID: <121391.c830663073@nixpkgs.nixlore.dev>
In-Reply-To: <121391@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#issuecomment-830663073
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callHackage` extracts only the necessary subset of the `tar`: <https://github.com/NixOS/nixpkgs/blob/d05202ea7c026640c18c9d058aa24a0469e7930d/pkgs/development/haskell-modules/make-package-set.nix#L144-L148>

I guess ratarmount is fine for now, we can always change things if we run into problems.
