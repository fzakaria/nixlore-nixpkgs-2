From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang won't build for bpf target
Date: Wed, 03 May 2023 06:31:15 +0000
Message-ID: <176128.c1532506886@nixpkgs.nixlore.dev>
In-Reply-To: <176128@nixpkgs.nixlore.dev>
References: <176128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176128#issuecomment-1532506886
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming that!
I've worked around the problem locally with https://github.com/NixOS/nixpkgs/commit/9128299d21bf96e496cbd230358c93120d5c86ec

Will open a PR with it after nixos 23.05 branched out; since it's not a new problem I believe it's better to wait than to mess with the toolchain at this point.
