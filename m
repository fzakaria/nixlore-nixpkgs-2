From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-derivation.nix: warn that meta.available is deprecated
Date: Sun, 23 Apr 2023 22:11:39 +0000
Message-ID: <227342.c1519180451@nixpkgs.nixlore.dev>
In-Reply-To: <227342@nixpkgs.nixlore.dev>
References: <227342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227342#issuecomment-1519180451
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you figure out why ofborg and Hydra evaluate `meta.available`? My intuition would be that this should not be evaluated normally, so the `inOfBorg` hack would not be necessary?

I think this change is best to have in after branch-off to give downstream and us a bit of time to deal with any unforeseen consequences. A changelog entry is also a good idea.
