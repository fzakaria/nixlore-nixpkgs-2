From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.vte: fix build
Date: Sun, 02 Oct 2022 20:14:15 +0000
Message-ID: <193930.c1264723937@nixpkgs.nixlore.dev>
In-Reply-To: <193930@nixpkgs.nixlore.dev>
References: <193930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193930#issuecomment-1264723937
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also saw that, and afterwards chose to use a different approach: not changing anything about the stdenv used (use clangStdenv everywhere) but instead adding a fix for the musl + clang combination
I have no idea if any cross-compilation stuff works now though
