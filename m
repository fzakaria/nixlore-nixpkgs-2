From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 3.3.2 -> 4.0.0
Date: Sat, 04 Jun 2022 12:43:19 +0000
Message-ID: <175752.c1146602053@nixpkgs.nixlore.dev>
In-Reply-To: <175752@nixpkgs.nixlore.dev>
References: <175752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175752#issuecomment-1146602053
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it looks like we're having the same problem with `libhuman_name` we had with `html2md`. It's generating both an rlib and dylib, but we only need the rlib:

- https://github.com/djudd/human-name/blob/master/Cargo.toml#L43
- https://github.com/latex-lsp/texlab/blob/master/Cargo.toml#L52
