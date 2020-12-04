From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Fri, 04 Dec 2020 10:49:24 +0000
Message-ID: <105783.c738714470@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-738714470
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Splitting Nixpkgs subsets off into flakes is something I'd like to see too but flakes aren't even in stable Nix yet (much less something most Nix users have sufficient experience with) and I think such a decision should be made for all such package subsets, not just this one.

While I expect splitting Nixpkgs into flakes to cause problems, this is exactly the package set that will probably work fine even as a non-flake separate repo because the dependency is just Firefox, and the extension version compatibility behaviour is better than a typical language-package-set native-dependency compatibility behaviour.
