From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Mon, 09 Oct 2023 17:29:04 +0000
Message-ID: <259629.c1753394495@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#issuecomment-1753394495
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @panicgh, thank you kindly for your review(s)!

I made updated all the versions to what `git show -s --format=nightly-%cs` showed me and removed the unused dependencies in my smuview derivation you mentioned .

I am still unsure about the `util-linux` and friends, but I'll remove them as well, after all, the linker doesn't complain about missing symbols.
