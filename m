From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.91.1 -> 1.91.2
Date: Sun, 10 Sep 2023 13:53:06 +0000
Message-ID: <254394.c1712820651@nixpkgs.nixlore.dev>
In-Reply-To: <254394@nixpkgs.nixlore.dev>
References: <254394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254394#issuecomment-1712820651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on matrix.c3d2.de without problems.

---

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 254394` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build and already failed to build on hydra master:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider: plain log <https://termbin.com/20fu>

  1 package failed to build and are new build failure:

- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist: plain log <https://termbin.com/8uyf>

9 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
