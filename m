From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake/setup.sh: allow for cmakeBuildDir to be configured
Date: Sat, 30 Apr 2022 23:05:31 +0000
Message-ID: <170697.c1114068741@nixpkgs.nixlore.dev>
In-Reply-To: <170697@nixpkgs.nixlore.dev>
References: <170697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170697#issuecomment-1114068741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable. Alternately/orthogonally, we might want to change the dir name to something less common like `_build` or `_build_worktree`.

Also, we will probably want to do the same for Meson: https://github.com/NixOS/nixpkgs/blob/28216de86bc6063692be892d2c883fd264ed57a6/pkgs/development/tools/build-managers/meson/setup-hook.sh#L23
