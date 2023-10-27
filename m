From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Fri, 27 Oct 2023 15:05:13 +0000
Message-ID: <248777.c1783072680@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1783072680
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd recommend sending an email explaining the whole problem and situation and trying to convince them of re-introducing something like RPATH (not RUNPATH).

It was the nix community's decision to use RUNPATH instead of RPATH. GNU's dynamic linker supports both.
