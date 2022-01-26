From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Wed, 26 Jan 2022 04:12:10 +0000
Message-ID: <156808.c1021844611@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1021844611
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not worried about python310 failures as that entire package set is mostly broken atm. `python39Packages.objax` builds successfully outside of nixpkgs-review for me. No idea why nixpkgs-review keeps doing this. 

cc @Mic92 for any thoughts?
