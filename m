From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Wed, 16 Sep 2020 17:39:34 +0000
Message-ID: <97444.c693556456@nixpkgs.nixlore.dev>
In-Reply-To: <97444@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#issuecomment-693556456
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The global node-packages (`pkgs/development/node-packages/node-packages.nix`) is updated too frequently.
I'm thinking about using a standalone generated `node-packages.nix` for the package.

What's the best practice about these npm packages as only build-dependency?

@jonringer
