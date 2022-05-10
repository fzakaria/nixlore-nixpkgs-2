From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroc-ice: 3.7.6 -> 3.7.7
Date: Tue, 10 May 2022 11:00:54 +0000
Message-ID: <172294.c1122240591@nixpkgs.nixlore.dev>
In-Reply-To: <172294@nixpkgs.nixlore.dev>
References: <172294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172294#issuecomment-1122240591
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172294` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- murmur_git
- zeroc_ice

  3 packages built:

- murmur
- zeroc-ice
- zeroc-ice-cpp11

The two broken packages are alias to `murmur` and `zeroc-ice`, so I think this is some bug.
