From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janeStreet: 0.14 -> 0.15
Date: Wed, 06 Jul 2022 00:43:09 +0000
Message-ID: <166033.c1175637208@nixpkgs.nixlore.dev>
In-Reply-To: <166033@nixpkgs.nixlore.dev>
References: <166033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166033#issuecomment-1175637208
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bcc32 you marked this PR as draft. As far as I tested (nix-review) it seems fine; is there something missing or can I merge it?

It's marked as a draft since it still includes a couple of large patches (especially `comby.patch`).

I suppose I'd like some advice here as a still-somewhat-new package maintainer.  Maybe the right thing to do with some of these _enormous_ patches is to just make the downstream package use version 0.14 for now, and make separate PRs upgrading them later on?  That way we can get this PR merged soon but without introducing a 1k-line patch file.

I'm also unmarking this as a draft.  If maintainers think it should just be merged as-is, I am okay with that too.
