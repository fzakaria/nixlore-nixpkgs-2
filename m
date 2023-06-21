From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Wed, 21 Jun 2023 23:09:58 +0000
Message-ID: <236367.c1601806455@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1601806455
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a legitimate problem/need here.
>
> There is an analogy between the Nix store and a memory-heap garbage collector.
>
> Most memory garbage collectors have the concept of a "weak reference" -- if an object has only weak references pointing to it (but not ordinary/strong references), it can be garbage collected, and those weak references become null or something similar.

I think you've gone the opposite direction here. The question was "why do you need this". Your answer was effectively "Given that I've decided I need this, here is the theory to explain its existence." It's not yet shown that it's reasonable to need this
