From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2 -> 8, overhaul tests
Date: Fri, 13 Aug 2021 18:38:36 +0000
Message-ID: <133556.c898650132@nixpkgs.nixlore.dev>
In-Reply-To: <133556@nixpkgs.nixlore.dev>
References: <133556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133556#issuecomment-898650132
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I've also noticed that my method of running the tests from `nixosTests.hardened` slightly defeats the point, because it wraps them in a `preload-hardened-malloc` call meaning we're not _actually_ testing the `environment.memoryAllocator.provider` setting's correct operation.
