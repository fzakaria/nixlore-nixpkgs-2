From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: fix "cant find <mysql.h>" when building with "withMySQL = true"
Date: Thu, 26 Nov 2020 12:18:20 +0000
Message-ID: <105006.c734266136@nixpkgs.nixlore.dev>
In-Reply-To: <105006@nixpkgs.nixlore.dev>
References: <105006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105006#issuecomment-734266136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105006` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

Builds with ``nix-build -E 'with import ./nixpkgs {}; postfix.override { withMySQL = true; }'``.
