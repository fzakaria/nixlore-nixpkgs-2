From: "mlen" <mlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskellPackages: update list of broken packages
Date: Sun, 28 Aug 2022 17:52:26 +0000
Message-ID: <185409.c1229518667@nixpkgs.nixlore.dev>
In-Reply-To: <185409@nixpkgs.nixlore.dev>
References: <185409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185409#issuecomment-1229518667
X-GitHub-Login: mlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance to backport this to 22.05? This seems to affect it too: `nix-shell -p haskell-language-server` fails because `hiedb` tests fail.
