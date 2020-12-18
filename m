From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Fri, 18 Dec 2020 18:19:34 +0000
Message-ID: <96368.c748242296@nixpkgs.nixlore.dev>
In-Reply-To: <96368@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#issuecomment-748242296
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what your derivation is, but i feel like that failure indicates bad linkage, perhaps experiment with patchelf and ldd?

Immediate edit: fwiw I might be talking out my arse here, I've not looked into this at all
