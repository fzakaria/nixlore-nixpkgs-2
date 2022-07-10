From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 05:53:10 +0000
Message-ID: <180931.c1179662062@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#issuecomment-1179662062
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smancill I’m fine with dropping things that are covered by other PRs (especially since boofuzz isn’t building for me now after running `nix store gc`). For example, I just dropped SDL2 to try to get the scope of rebuilds needed down.
