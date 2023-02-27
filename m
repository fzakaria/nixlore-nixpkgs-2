From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nixos/headscale: Update openidconnect options to be in sync with package
Date: Mon, 27 Feb 2023 09:55:47 +0000
Message-ID: <215438.c1446028475@nixpkgs.nixlore.dev>
In-Reply-To: <215438@nixpkgs.nixlore.dev>
References: <215438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215438#issuecomment-1446028475
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we should merge this first, so that it's at all possible to configure oidc on 22.11, then we can open a discussion about backporting the module from master later. (I don't think we generally do this, my original comment was only talking about backporting the package updates)

As for adding these options to the module on master, I'll file a PR for it, but it's orthogonal to this PR, and is not a pressing concern since it's a freeform module
