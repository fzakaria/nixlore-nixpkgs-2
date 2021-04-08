From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipympl: fix build
Date: Thu, 08 Apr 2021 16:55:23 +0000
Message-ID: <118820.c815983550@nixpkgs.nixlore.dev>
In-Reply-To: <118820@nixpkgs.nixlore.dev>
References: <118820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118820#issuecomment-815983550
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118820` at fff5829b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.ipympl <https://gist.github.com/238fc89576422e305d3bb93aba225b42>
- python39Packages.ipympl <https://gist.github.com/053059dc86b6e94e5a295e59b26c7077>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118820` at fff5829b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.ipympl <https://gist.github.com/bca753feeadb1537cc180e70c8e1a380>
- python39Packages.ipympl <https://gist.github.com/2ca3630215b5f348789ad2ca9517124d>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
