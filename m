From: "Gau-thier" <Gau-thier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Mon, 17 Jan 2022 21:38:42 +0000
Message-ID: <140774.c1014904145@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1014904145
X-GitHub-Login: Gau-thier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the pull requests https://github.com/NixOS/nixpkgs/pull/147964 and https://github.com/NixOS/nixpkgs/pull/154046 this will be fixed soon.

But I am curious to understand how to implement this workaround:

> > Is there any workaround?
> 
> https://github.com/srid/haskell-template/blob/6ecc41c90bc063a4649694533090982bfa5ca47b/flake.nix#L19-L30

I have a basic `shell.nix` provided on my project, and I don't have any clue on how to do this fix... Any help/explanation would be nice.
