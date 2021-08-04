From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: move makeWrapper to nativeBuildInputs
Date: Wed, 04 Aug 2021 17:47:04 +0000
Message-ID: <132685.c892850470@nixpkgs.nixlore.dev>
In-Reply-To: <132685@nixpkgs.nixlore.dev>
References: <132685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132685#issuecomment-892850470
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yeah I was mostly just curious to see how many things actually do depend on qemu - `11~100` is actually a lot lower than I expected and doesn't seem that bad! And wouldn't any nixos tests that build a system closure (presumably most of them) be rebuilt any time anything in the channel changes anyway?

So I kinda question whether it's impactful enough to need to go through staging, but *shrug* feel free to change it o:
