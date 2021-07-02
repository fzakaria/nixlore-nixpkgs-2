From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Fri, 02 Jul 2021 09:55:11 +0000
Message-ID: <128856.c872874141@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-872874141
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cburstedde awesome to have some senior academics on board :) Are you aware of `nixfmt`? I'm kind of torn here, on the one hand I'd like to have everything formatted canonical (using `nixfmt`, for example), on the other hand I totally get why you would want to organize the arguments attributes each in a new line... Keep the formatting at your choice, just be aware of the tool if it every comes handy smile

I went with my understanding of the guidelines, may have missed out on some. Feel free to realign if you like.

> **But**: This seems to break the build of `getdp` for me. I'm not yet entirely sure why, yet. My tip, you could use `nix-review pr 128856` to spot these kind of errors - IIRC it build all packages which depend on the changed one. If you are already using flakes, that would be `nix run nixpkgs#nixpkgs-review pr 128856`.
> 
> I really appreciate that you volunteer to be a maintainer for `petsc`, but we have to fix the build error on `getdp`.

Thanks for your kind welcome. Let me know if there's anything left to address.
