From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] perlPackages.ConvertASN1: 0.27 -> 0.33
Date: Sat, 25 Sep 2021 15:44:44 +0000
Message-ID: <139440.c927139207@nixpkgs.nixlore.dev>
In-Reply-To: <139440@nixpkgs.nixlore.dev>
References: <139440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139440#issuecomment-927139207
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139440` at acf683f0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openxpki <https://gist.github.com/52d9476b9849c8077dff01a59cd58b4f>

  22 packages built successfully:

- john
- lbdb
- perl530Packages.CatalystAuthenticationStoreLDAP
- perl530Packages.ConvertASN1
- perl530Packages.CryptPKCS10
- perl530Packages.CryptPerl
- perl530Packages.CryptX509
- perl530Packages.NetLDAP (perl530Packages.perlldap)
- perl530Packages.NetLDAPServer
- perl530Packages.NetLDAPServerTest
- perl532Packages.CatalystAuthenticationStoreLDAP
- perl532Packages.ConvertASN1
- perl532Packages.CryptPKCS10
- perl532Packages.CryptPerl
- perl532Packages.CryptX509
- perl532Packages.NetLDAP (perl532Packages.perlldap)
- perl532Packages.NetLDAPServer
- perl532Packages.NetLDAPServerTest
- rt
- shelldap
- smokeping
- sympa

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139440` at acf683f0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openxpki <https://gist.github.com/7cd80d65a2e3e064467a5910b181edae>

  22 packages built successfully:

- john
- lbdb
- perl530Packages.CatalystAuthenticationStoreLDAP
- perl530Packages.ConvertASN1
- perl530Packages.CryptPKCS10
- perl530Packages.CryptPerl
- perl530Packages.CryptX509
- perl530Packages.NetLDAP (perl530Packages.perlldap)
- perl530Packages.NetLDAPServer
- perl530Packages.NetLDAPServerTest
- perl532Packages.CatalystAuthenticationStoreLDAP
- perl532Packages.ConvertASN1
- perl532Packages.CryptPKCS10
- perl532Packages.CryptPerl
- perl532Packages.CryptX509
- perl532Packages.NetLDAP (perl532Packages.perlldap)
- perl532Packages.NetLDAPServer
- perl532Packages.NetLDAPServerTest
- rt
- shelldap
- smokeping
- sympa

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
