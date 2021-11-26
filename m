From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Fri, 26 Nov 2021 16:27:07 +0000
Message-ID: <147077.c980104440@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-980104440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae I believe that's pretty much what the `lexicalLessThan` does here, except that `isPrefix` is inlined (notably `isPrefix` doesn't currently exist for lists).

However this will become irrelevant soon, as https://github.com/NixOS/nix/issues/5627 has been merged, which makes this much faster anyways :)
