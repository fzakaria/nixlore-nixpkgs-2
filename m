From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Mon, 22 May 2023 17:45:27 +0000
Message-ID: <233439.c1557640922@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1557640922
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Given #146515 is unmerged and references changes to the NixOS module logic for some paths, this can have consequences we would need to stabilize during the beta.
> 
> That one isn't needed at all for anything. It merely allows taking advantage of a new optional Nix feature (which overall isn't worth its cost if you ask me).

But what happens if someone uses this optional Nix feature? Will it fail in some unknown ways? What are the expectations of our users in that regards?

> > Also, I was made aware of [NixOS/nix#8294](https://github.com/NixOS/nix/issues/8294) which is not fixed in 2.15.0 AFAIK.
> 
> Uh indeed, there should be a point release for that one

Awesome. :)
