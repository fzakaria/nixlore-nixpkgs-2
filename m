From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Thu, 07 Jan 2021 20:49:04 +0000
Message-ID: <108010.c756375483@nixpkgs.nixlore.dev>
In-Reply-To: <108010@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#issuecomment-756375483
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used `hnix-store-core 0_4_0_0` around until Stackage unpin would happen.

`sorki` said the `hnix-store-remote` can run the test suite, so with `hnix-store-core 0_4_0_0` supplied after the expression regeneration the `hnix-store-remote` should build fine.

Current patch state addresses the current situation in projects.
