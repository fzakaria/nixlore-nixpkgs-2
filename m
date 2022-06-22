From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update
Date: Wed, 22 Jun 2022 17:33:16 +0000
Message-ID: <178520.c1163418205@nixpkgs.nixlore.dev>
In-Reply-To: <178520@nixpkgs.nixlore.dev>
References: <178520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178520#issuecomment-1163418205
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why is vimPlugins.fugitive marked as broken ?

@teto, I'm also confused by this, I think it's a quirk of `nixpkgs-review`, it's not broken, but for some reason it's skipping them.

I manually tested building all the plugins marked as broken or skipped, and they all build for me without issue except for `vimPlugins.cmp-pandoc-nvim` on `aarch64-darwin` (which makes sense since it depends on `python3Packages.pyopenssl` which is marked as broken on that system).
