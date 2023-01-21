From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Sat, 21 Jan 2023 20:31:13 +0000
Message-ID: <211776.c1399327298@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399327298
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fair enough. it sounds like the bootstrap stuff should make this easier if we just wait for that. i want to investigate a (temporary) source patch, but no idea when i’ll have the time for that.

what about the nixos-22.11 branch though? what was the motivation for backporting the nheko update? unless it was a security fix or something, i’d push to revert that branch to a version that builds on arm (any 0.10.x, i think).

> On Jan 21, 2023, at 13:10, Michele Guerini Rocco ***@***.***> wrote:
> 
> Well, then I guess it stays broken because this is unfeasible.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you commented.
