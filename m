From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-sitter: 0.20.2 -> 0.20.4 and updater script fixes
Date: Sat, 29 Jan 2022 19:15:28 +0000
Message-ID: <156488.c1024970452@nixpkgs.nixlore.dev>
In-Reply-To: <156488@nixpkgs.nixlore.dev>
References: <156488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156488#issuecomment-1024970452
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims 15e1696532ef874befb555cde22d7a240f5669df `tree-sitter: update grammars` broke `difftastic` in `master`: https://hydra.nixos.org/build/165602918. Noticed during review of https://github.com/NixOS/nixpkgs/pull/157184#issuecomment-1024969270
