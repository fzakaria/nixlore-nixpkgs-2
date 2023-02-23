From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: move NIX_CFLAGS_COMPILE to the env attrset
Date: Thu, 23 Feb 2023 16:39:21 +0000
Message-ID: <217206.c1442088852@nixpkgs.nixlore.dev>
In-Reply-To: <217206@nixpkgs.nixlore.dev>
References: <217206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217206#issuecomment-1442088852
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-build -A glm
> error: The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘NIX_CFLAGS_COMPILE’ attribute is of type list.
> (use '--show-trace' to show detailed location information)
> ```
> 
> I take it this makes it impossible to use a list of strings for cflags?

see commit messages
