From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.callCabal2nix: allow setting source filter
Date: Thu, 01 Dec 2022 19:44:47 +0000
Message-ID: <195285.c1334297397@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285#issuecomment-1334297397
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have a named-argument version of callCabal2nixWithOptions

I agree, but I'll have to think what a good name is and what the right point to insert this is – we have a lot of interrelated and layered stuff in `make-package-set.nix`.
