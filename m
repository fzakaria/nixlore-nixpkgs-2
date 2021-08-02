From: "maggicl" <maggicl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 11:45:51 +0000
Message-ID: <132407.c890959742@nixpkgs.nixlore.dev>
In-Reply-To: <132407@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#issuecomment-890959742
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First contribution to Nix/Nixos, hope everything follows the conventions and it is at least decent quality. Couple of notes:

- building the man pages requires two pip packages that are not in nixpkgs, and they are currently built in a let expression surrounding the derivation. The proper way to do it is probably to package these two dependencies properly, but I'm unsure if I should open other PRs for them or do it here.
- I'm not sure what to put in the "maintainer" field, i.e. if I should add myself to one of the maintainer groups or someone should "adopt" the package.

Feedback is appreciated :+1:
