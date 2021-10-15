From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: darwin.adv_cmds
Date: Fri, 15 Oct 2021 00:17:41 +0000
Message-ID: <103172.c943858192@nixpkgs.nixlore.dev>
In-Reply-To: <103172@nixpkgs.nixlore.dev>
References: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172#issuecomment-943858192
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, is there some reason why we can't build `adv_cmds` on Hydra? It seems the package itself is missing the `meta.license`.

While the license from the package itself is unclear (there is many declarations there, one for each program), Gentoo at least seems to consider it to use BSD: https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-apps/darwin-miscutils/darwin-miscutils-12.ebuild?id=56d30f30691c40e606d848ffbafac8029750bb99#n25
