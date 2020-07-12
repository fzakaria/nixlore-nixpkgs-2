From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avocode: 4.7.0 -> 4.7.3
Date: Sun, 12 Jul 2020 19:51:26 +0000
Message-ID: <92117.c657267432@nixpkgs.nixlore.dev>
In-Reply-To: <92117@nixpkgs.nixlore.dev>
References: <92117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92117#issuecomment-657267432
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 92117"`.

Results when executing binary:
`/nix/store/y0gmrsslyj5wvl10h9lhha2cf568wzhv-avocode-4.7.3/bin/avocode: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory`
