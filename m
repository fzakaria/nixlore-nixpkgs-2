From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: remove
Date: Wed, 11 May 2022 22:42:18 +0000
Message-ID: <170278.c1124358888@nixpkgs.nixlore.dev>
In-Reply-To: <170278@nixpkgs.nixlore.dev>
References: <170278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170278#issuecomment-1124358888
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that this causes an error evaluating `nodePackages` due to: https://github.com/NixOS/nixpkgs/blob/c7b10b6df9f3d2b1c9833db13aa53d9973b0f030/pkgs/development/node-packages/node-packages.json#L197

That line should be removed and `./generate.sh` re-run to update the package set.
