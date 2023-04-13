From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: enableParallelBuilding=true
Date: Thu, 13 Apr 2023 17:58:51 +0000
Message-ID: <223663.c1507394466@nixpkgs.nixlore.dev>
In-Reply-To: <223663@nixpkgs.nixlore.dev>
References: <223663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223663#issuecomment-1507394466
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No failures with `repeat 10 nix build ".#gpgme" --rebuild --cores 24`

1m 5s -> 33s
