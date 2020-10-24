From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: fix llvm backend, add passthru.tests
Date: Sat, 24 Oct 2020 09:30:01 +0000
Message-ID: <101423.c715887855@nixpkgs.nixlore.dev>
In-Reply-To: <101423@nixpkgs.nixlore.dev>
References: <101423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101423#issuecomment-715887855
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about a wrapper that checks whether ghdl-llvm is launched from a nix-shell and prints a hint to use nix-shell otherwise?

This would not be a complete solution since someone may find other ways to allow linking with libz. I think the best solution would be to create a simple page for ghdl on the Nixos wiki at https://nixos.wiki/ and/or create a small ghdl section in the nixpkgs manual.

> Thanks, looks good and I'll cherry-pick your updates onto the PR, if it's ok for you.

By all means.
