From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: add `number`
Date: Fri, 22 Jul 2022 11:31:17 +0000
Message-ID: <181834.c1192477630@nixpkgs.nixlore.dev>
In-Reply-To: <181834@nixpkgs.nixlore.dev>
References: <181834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181834#issuecomment-1192477630
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually yes, me. I don't like having a type of floats that's not a type of floats.

A new type is fine, all that's left is to bikeshed over the name.

I don't think `numeric` says anything different than `number` (if anything we should prefer nouns over adjectives), and I don't think it's reasonable to worry about Nix getting support for numbers outside of ℝ, so I'm still happy with the current state of this PR.
