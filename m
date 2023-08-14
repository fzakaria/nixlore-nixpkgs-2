From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.9 -> 0.5.10
Date: Mon, 14 Aug 2023 08:37:24 +0000
Message-ID: <248998.c1676916876@nixpkgs.nixlore.dev>
In-Reply-To: <248998@nixpkgs.nixlore.dev>
References: <248998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248998#issuecomment-1676916876
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://logs.ofborg.org/?key=nixos/nixpkgs.248998&attempt_id=2453b5bd-6790-471c-8c11-424b4f8455ba
> 
> Looks like this doesn't work on `aarch64-darwin`.

Ugh, we found a rust bug here, huh. I'll just turn off any and all rust-induced relro, that should fix it.
