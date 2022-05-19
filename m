From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 23:32:37 +0000
Message-ID: <173568.c1132298437@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1132298437
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `{ _type = "if"; ... }` is an attrset, not a string.
> 
> Or is it?

Yes, [according to the nix language specification](https://nixos.org/manual/nix/unstable/expressions/language-values.html) it is an attrset, not a string.
