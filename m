From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: mkDefault over the common config
Date: Sat, 12 Dec 2020 22:22:16 +0000
Message-ID: <106395.c743913425@nixpkgs.nixlore.dev>
In-Reply-To: <106395@nixpkgs.nixlore.dev>
References: <106395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106395#issuecomment-743913425
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merging strategy should probably complain about conflicts, not favour enabling options, so that any conflicts have to be resolved explicitly (and IMHO the best way to do that would then be to sprinkle `mkDefault`s on the individual relevant settings in `common-config.nix`).
