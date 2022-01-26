From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch GHC 9.0.2 and GHC 9.2.1 to bignum-native
Date: Wed, 26 Jan 2022 13:26:45 +0000
Message-ID: <156835.c1022195947@nixpkgs.nixlore.dev>
In-Reply-To: <156835@nixpkgs.nixlore.dev>
References: <156835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156835#issuecomment-1022195947
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did this use to work correctly?

Binaries don't appear to be linking against gmp, so maybe the package db entry is to be expected?!
