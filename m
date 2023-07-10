From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitterentropy: 3.3.1 -> 3.4.1
Date: Mon, 10 Jul 2023 16:41:09 +0000
Message-ID: <241671.c1629334076@nixpkgs.nixlore.dev>
In-Reply-To: <241671@nixpkgs.nixlore.dev>
References: <241671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241671#issuecomment-1629334076
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream discussion around rng-tools and current kernels: https://github.com/nhorman/rng-tools/issues/195
This discussion mentions, that rng-tools do not initialize jitterentropy correctly when running in a VM without increasing the timeout of jitterentropy.
