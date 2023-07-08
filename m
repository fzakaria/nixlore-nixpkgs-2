From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix*: remove not necessary imports
Date: Sat, 08 Jul 2023 12:27:25 +0000
Message-ID: <242028.c1627214495@nixpkgs.nixlore.dev>
In-Reply-To: <242028@nixpkgs.nixlore.dev>
References: <242028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242028#issuecomment-1627214495
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is designed to handle this.

There's been an edge case case with `disabledModules`, but that's been fixed a long time ago, and even then the deduplication worked fine.
