From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.8.3, 8.8.4, 8.10.1: disable profiled builds on aarch64 to avoid 2GB output limit (backport)
Date: Sat, 01 Aug 2020 06:45:15 +0000
Message-ID: <94372.c667483505@nixpkgs.nixlore.dev>
In-Reply-To: <94372@nixpkgs.nixlore.dev>
References: <94372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94372#issuecomment-667483505
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These ghc branches apparently aren't supported there.  They're bootstrapped from 8.6.3-binary which does not have aarch64 version.  On master that was solved by 5180ec350 (after 3c7ef6bc).
