From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Sat, 26 Aug 2023 01:17:05 +0000
Message-ID: <246244.c1694099278@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1694099278
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, it's in `/nix/store/5702fsdnzk6a6ibb5679chgsqcg6hmv3-fortify-headers-1.1alpine1/include/stdio.h`, guessing an `snprintf` call. Could be related to this apparently using clang. Will dig further in the morning.
