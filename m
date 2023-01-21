From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deprecate docbook options
Date: Sat, 21 Jan 2023 21:50:14 +0000
Message-ID: <210917.c1399339295@nixpkgs.nixlore.dev>
In-Reply-To: <210917@nixpkgs.nixlore.dev>
References: <210917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210917#issuecomment-1399339295
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not seen an out-of-tree module add chapters to the manual

To summarize what I've found in sourcegraph for `meta.doc`:
 - [x] nix-darwin, which implements and/or vendors [some docbook-based generation logic](https://sourcegraph.com/github.com/LnL7/nix-darwin/-/blob/doc/manual/default.nix). It can migrate at its own pace.
 - [x] flyingcircus/fc-nixos, which uses branches per NixOS release, so being compatible with two releases in one file is not a concern for them.

> not go through a deprecation period

Sounds good to me
