From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.4+k3s1 -> 1.26.5+k3s1
Date: Sat, 08 Jul 2023 12:24:14 +0000
Message-ID: <239030.c1627210772@nixpkgs.nixlore.dev>
In-Reply-To: <239030@nixpkgs.nixlore.dev>
References: <239030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239030#issuecomment-1627210772
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that there's now a 1.26.6.

I'll run `nix-shell maintainers/scripts/update.nix --argstr package k3s_1_26`, verify tests pass on that, and squash that commit into this.

Might as well update us as far forward as we can if there's no surprises there.
