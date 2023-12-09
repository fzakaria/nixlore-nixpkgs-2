From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kak-lsp: Fix missing Perl dependency
Date: Sat, 09 Dec 2023 01:36:14 +0000
Message-ID: <217658.c1848074693@nixpkgs.nixlore.dev>
In-Reply-To: <217658@nixpkgs.nixlore.dev>
References: <217658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217658#issuecomment-1848074693
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217658` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kak-lsp (kakounePlugins.kak-lsp)

`strings results/kak-lsp/bin/kak-lsp | grep perl --color` reveals that perl is only referenced with the full store path.
LGTM, thanks!
