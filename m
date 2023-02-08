From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Wed, 08 Feb 2023 19:16:18 +0000
Message-ID: <215187.c1423115781@nixpkgs.nixlore.dev>
In-Reply-To: <215187@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#issuecomment-1423115781
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues related to `butin_llvm=OFF` on 6.28:

https://github.com/root-project/root/issues/11920
https://github.com/root-project/root/issues/12151
https://github.com/root-project/root/issues/12152
https://github.com/root-project/root/issues/12156

https://github.com/root-project/root/issues/11920 is reproduced with a Nix flake. (Nix flake + Docker enables turn-key reproduction with no dependency but Docker!) A Gentoo reproduction is in an issue comment.
