From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-serve: fix NIX_SECRET_KEY_FILE
Date: Fri, 03 Dec 2021 16:14:29 +0000
Message-ID: <148201.c985646523@nixpkgs.nixlore.dev>
In-Reply-To: <148201@nixpkgs.nixlore.dev>
References: <148201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148201#issuecomment-985646523
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's 3 nix commands run in nix-serve https://github.com/edolstra/nix-serve/blob/fefa88d82ead34d1ad97cc68cccae9412accfc1f/nix-serve.psgi

2 `nix dump-path`
1 `nix-log`

so we should pin it to `nix_2_3` for now 
also there's https://github.com/edolstra/nix-serve/issues/28
