From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhall-json, dhall-lsp-server, dhall-yaml: unmark as broken
Date: Wed, 13 Jan 2021 06:28:46 +0000
Message-ID: <109126.c759236262@nixpkgs.nixlore.dev>
In-Reply-To: <109126@nixpkgs.nixlore.dev>
References: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126#issuecomment-759236262
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout sounds good, thanks! I've dropped `dhall-yaml` from this PR; I'll do what you suggest and see if I can reproduce the error for `tasty-expected-failure` without Nix and report upstream, then open another PR to address the issue with `dhall-yaml`.
