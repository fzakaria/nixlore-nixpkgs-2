From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Fri, 10 Feb 2023 16:16:49 +0000
Message-ID: <215187.c1426037468@nixpkgs.nixlore.dev>
In-Reply-To: <215187@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#issuecomment-1426037468
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off-topic:

I'm trying to build a nix shell for ROOT development (preferably w/ flake so that the inputs can be pinned more easily).
While I know I can easily require the `buildInputs` of `root` to be available in my nix shell, I don't know an easy way to convert the nix build instructions (mainly `cmake` flags) to a script so that I can interactively compile ROOT OUTSIDE of the `/nix` store. Any suggestions on this (I can always manually copy the `cmake` flags, but it will be less consistent)?

(Note that I believe currently building stuff with flake requires the full working directory to be copied to the store, which is very expensive if we do frequent changes to the code base itself)
