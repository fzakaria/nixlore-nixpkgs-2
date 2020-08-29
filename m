From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Encourage maintainers to test cross-building
Date: Sat, 29 Aug 2020 10:00:00 +0000
Message-ID: <96568.c683267836@nixpkgs.nixlore.dev>
In-Reply-To: <96568@nixpkgs.nixlore.dev>
References: <96568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96568#issuecomment-683267836
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-platform is too wide, there are too many different archs to compile to. We also do not have any cross CI (I don't count the cross Hydra set for master, its not used for gating). We first need to define what archs to support (Tier 2 if I am correct, see https://github.com/NixOS/rfcs/pull/46).

If you need stability I suggest sticking to a stable release.
