From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.memfd: mark supported on linux only
Date: Sat, 20 May 2023 16:13:21 +0000
Message-ID: <233003.r1435421628@nixpkgs.nixlore.dev>
In-Reply-To: <233003@nixpkgs.nixlore.dev>
References: <233003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233003#pullrequestreview-1435421628
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If it is linux-specific, it's `supported-platforms` should be `platforms.linux` instead.

I am happy to regenerate the package set for you—I assume it is no longer possible to do this due to the clash between DocTest and doctest on macOS' case insensitive file system.
