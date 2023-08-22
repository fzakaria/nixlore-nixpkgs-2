From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Tue, 22 Aug 2023 15:01:19 +0000
Message-ID: <248777.c1688363240@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1688363240
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-ld` is a nice tool, but it does not solve https://github.com/NixOS/nixpkgs/issues/327854 , especially when a nix binary loads a shared library, which does not have `runpath`s to nix store.

Vanilla Python packages in manylinux2014 ABI do not have `runpath`s.
