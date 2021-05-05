From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: unbreak
Date: Wed, 05 May 2021 11:38:53 +0000
Message-ID: <121668.c832620028@nixpkgs.nixlore.dev>
In-Reply-To: <121668@nixpkgs.nixlore.dev>
References: <121668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121668#issuecomment-832620028
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a look at it and thought it could be done by preprocessing the patch to only apply to those two files.

Nope `src/Nix/Fresh.hs` doesn't apply because the comment above the instance was updated in the mean time.
