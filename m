From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Mon, 30 Oct 2023 14:40:51 +0000
Message-ID: <231513.c1785364627@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1785364627
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight is right, this does not make use of FOD (don't comment before drinking your morning tea folks!). I think I misread [this call](https://github.com/nzbr/pnpm2nix-nzbr/blob/65aa6051625ddd50f39aa3a726ea3c6971535fb8/derivation.nix#L92) and invented a `outputHash` out of nowhere...

I'm not sure what the stance is on using something like `pnpm store add` for nixpkgs' purposes then, I'll leave that to the experts. It _is_ exciting to see movement on this issue at least :-).
