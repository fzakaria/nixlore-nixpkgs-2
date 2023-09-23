From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Sat, 23 Sep 2023 21:56:46 +0000
Message-ID: <255192.c1732417695@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1732417695
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed https://gcc.gnu.org/PR111527 for longer term solution in `gcc`. Switched to direct `gcc` patching to mangle `NIX_STORE` references out of `__FILE__` macros.

The patches still are able to reduce `nix` and `pipewire` closure. Ready for review.
