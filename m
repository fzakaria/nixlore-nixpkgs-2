From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.09] nomad: 0.11.4 -> 0.11.8, 0.12.2 -> 0.12.9
Date: Fri, 11 Dec 2020 21:03:55 +0000
Message-ID: <106416.r550576463@nixpkgs.nixlore.dev>
In-Reply-To: <106416@nixpkgs.nixlore.dev>
References: <106416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106416#pullrequestreview-550576463
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on what I was told last time I did a backport like this (and the docs I was pointed to, [CONTRIBUTING.md#backporting-changes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes)), shouldn't this cherry-pick individual commits for each version bump, i.e.:
0.12:
https://github.com/NixOS/nixpkgs/commit/168a85b122b2c425099ceeef89516f18a7845918
https://github.com/NixOS/nixpkgs/commit/d63af62a6eff7516a8189ecf9cc3f0a7b61de590
https://github.com/NixOS/nixpkgs/commit/dff0cadbc6c631c65fe7f1fe27a587e934a4b897
https://github.com/NixOS/nixpkgs/commit/ed6f7108df0d37cd14bf5523ceb796c18511ed9a
https://github.com/NixOS/nixpkgs/commit/e8469ca6537b68291e9bac4e1259fe40577b24be

0.11:
https://github.com/NixOS/nixpkgs/commit/decc5fbbc6d17119ac9b27f4d119253fe349350f
https://github.com/NixOS/nixpkgs/commit/2ff401dd59283ad249c70834bd99db27dede722a
https://github.com/NixOS/nixpkgs/commit/2f878691902955edc63c057009d765e8ec978e18
