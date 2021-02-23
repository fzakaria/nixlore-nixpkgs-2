From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Tue, 23 Feb 2021 08:02:13 +0000
Message-ID: <112928.c783988974@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783988974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `gcc_latest` with optmizations wouldn't solve problems for people running `nix-shell` for development and using provided gcc.
> Or am I missing something?

No we would also need something like `fastStdenv = overrideCC stdenv gcc_latest;`. Or maybe move this over to https://github.com/numtide/devshell
