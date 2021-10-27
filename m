From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Wed, 27 Oct 2021 09:26:00 +0000
Message-ID: <139621.c952720952@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-952720952
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre Thanks! Is this the way Node packages are commonly packaged in Nixpkgs, including the entire node2nix composition in the source tree and using the `-composition.nix`? Anyway, I've split the files from your Gist into their own mkDerivation files and an overlay, and can confirm that the full Hasura CLI works.
