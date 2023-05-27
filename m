From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp-module's build-asdf-system's flags attribute is ignored.
Date: Sat, 27 May 2023 09:46:56 +0000
Message-ID: <233465.c1565309492@nixpkgs.nixlore.dev>
In-Reply-To: <233465@nixpkgs.nixlore.dev>
References: <233465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233465#issuecomment-1565309492
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think wrapLisp in default.nix will have less impact on binary cache, because only the dependencies of nyxt will be rebuilt. On the other hand, currently magicl is broken because of heap exhaustion, so increasing it globally would fix that. I'm not sure which is the best
