From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Mon, 03 Jan 2022 14:12:09 +0000
Message-ID: <152859.c1004118863@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1004118863
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can muster neither the time nor energy to do so. Since the build was successful, everyone should be able to substitute the corrupted store path from `cache.nixos.org`.

I would also not rule out that this was an issue with builders, as there was other weird stuff happening like derivations failing in <https://github.com/NixOS/nixpkgs/blob/75a86ab9f5691930f79de6c72e9f80eb280cf2dd/pkgs/stdenv/generic/setup.sh#L406>
