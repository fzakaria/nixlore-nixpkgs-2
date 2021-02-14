From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: add desktop file, maintainer; other fixups
Date: Sun, 14 Feb 2021 05:45:40 +0000
Message-ID: <112767.c778731317@nixpkgs.nixlore.dev>
In-Reply-To: <112767@nixpkgs.nixlore.dev>
References: <112767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112767#issuecomment-778731317
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > gkrellm: fix IOKit argument and make non-optional
> 
> IOKit is still optional because it is behind lib.optionals which is only enabled on darwin. Because nix evals lazy it is never used on linux.

Sorry, I was being lazy with my wording.  The IOKit parameter in gkrellm/default.nix is now non-optional, and the value being passed in all-packages.nix is now fixed.  I'll include fixed wording in the commit message when I squash.
