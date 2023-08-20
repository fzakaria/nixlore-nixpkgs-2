From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix `lsp_2_1_0_0` and `hls-plugin-api` on `haskell-updates`
Date: Sun, 20 Aug 2023 09:13:29 +0000
Message-ID: <250095.c1685233351@nixpkgs.nixlore.dev>
In-Reply-To: <250095@nixpkgs.nixlore.dev>
References: <250095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250095#issuecomment-1685233351
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lsp_2_1_0_0` is done in https://github.com/NixOS/nixpkgs/pull/249708/commits/dba9d4e33a2dd73d052aee9f71f494b086d43647; HLS is a bit more involved (fixing hls-plugin-api alone is not enough), I started work on it and will consult with the HLS nixpkgs maintainer @maralorn when he gets back.
