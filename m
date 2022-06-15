From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.molecule{,-docker}: init
Date: Wed, 15 Jun 2022 18:16:17 +0000
Message-ID: <156612.r1007934858@nixpkgs.nixlore.dev>
In-Reply-To: <156612@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612#pullrequestreview-1007934858
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It would be nice to specify `format`, e.g. `format = "setuptools"`.

And please either add `pytestCheckHook` to `checkInputs`, specify `checkPhase`, or set `doCheck = false` with the reason as an inline comment.
