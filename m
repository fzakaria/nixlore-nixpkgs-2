From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-{agent,cnix-expr}: Force use of propagated boehmgc
Date: Wed, 17 Nov 2021 23:58:46 +0000
Message-ID: <146388.c972338259@nixpkgs.nixlore.dev>
In-Reply-To: <146388@nixpkgs.nixlore.dev>
References: <146388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146388#issuecomment-972338259
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've accidentally learned that the bdw-gc dependency isn't necessary in the cabal file either. I'm removing the bdw-gc reference in 0.9, so this change won't be necessary (and need to be reverted). I'm glad we can keep it simple, which is the best outcome. Sorry for the noise.
