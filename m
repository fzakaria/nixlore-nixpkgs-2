From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.86.0 -> 1.87.0
Date: Wed, 05 Jul 2023 14:13:40 +0000
Message-ID: <241693.r1514634715@nixpkgs.nixlore.dev>
In-Reply-To: <241693@nixpkgs.nixlore.dev>
References: <241693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241693#pullrequestreview-1514634715
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this, was off for 4th of July yesterday.

This should close #239833, may be worth asking someone who uses sqlite to test, but probably not worth blocking merging on confirmation that it fixes things.

This is running on my server and working fine.

------

Result of `nixpkgs-review pr 241693` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  8 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse.dist

Reviewed-by: sumnerevans <sumnerevans@users.noreply.github.com>
