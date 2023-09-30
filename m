From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: fix vendor hash
Date: Sat, 30 Sep 2023 20:15:58 +0000
Message-ID: <258252.c1741851035@nixpkgs.nixlore.dev>
In-Reply-To: <258252@nixpkgs.nixlore.dev>
References: <258252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258252#issuecomment-1741851035
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `src`-hash still matches: could it be that a dependency from a direct dependency in the `composer.json` has changed and so the `vendorHash` changed but not the `src`-hash?
