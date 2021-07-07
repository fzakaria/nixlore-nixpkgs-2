From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Wed, 07 Jul 2021 12:27:29 +0000
Message-ID: <129427.c875561055@nixpkgs.nixlore.dev>
In-Reply-To: <129427@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#issuecomment-875561055
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split the basic checks in a separate derivation and made GHA only build that.

The checks only trigger on master/release-* branches.

Ideally we'd also run the two full evals, but they each take 16GB and 19GB of memory which takes quite a while due to a large swap usage.
