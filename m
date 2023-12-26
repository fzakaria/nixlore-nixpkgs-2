From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ocis
Date: Tue, 26 Dec 2023 22:08:15 +0000
Message-ID: <230190.c1869795149@nixpkgs.nixlore.dev>
In-Reply-To: <230190@nixpkgs.nixlore.dev>
References: <230190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230190#issuecomment-1869795149
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some hassles to deal with on this one.
- PNPM usage: https://github.com/NixOS/nixpkgs/issues/231513
- Image assets downloaded with curl (and no hashes or revisions)
- Code generation tools and code repositories downloaded by `bingo` https://github.com/bwplotka/bingo
