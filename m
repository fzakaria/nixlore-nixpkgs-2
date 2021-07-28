From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 28 Jul 2021 11:35:19 +0000
Message-ID: <128749.c888238329@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-888238329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we shouldn't add any of those packages to Nixpkgs then. Probably super unpopular opinion but even without flakes we have great mechanism for composition.

And what do we do with the packages we already have that do this?

Also this doesn't solve the problem.

> We already had enough trouble in the Go and Rust world due to these issues.

Do we? The only problem I know of is when the hash generation changes when the go/rust are updated. Otherwise those packages are a lot easier to use than having to use node2nix.

Edit: and that go has sometimes problems with case insensitive file systems.
