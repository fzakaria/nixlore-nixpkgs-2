From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 248 -> 251
Date: Wed, 04 Oct 2023 13:41:29 +0000
Message-ID: <257426.r1657569358@nixpkgs.nixlore.dev>
In-Reply-To: <257426@nixpkgs.nixlore.dev>
References: <257426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257426#pullrequestreview-1657569358
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since https://github.com/NixOS/nixpkgs/pull/257635 got merged this builds now and the resulting binary runs fine.

I think you forgot to delete the `fix-test_fit.patch` file, otherwise I think this should can be merged.

6 packages built:
diffoscope diffoscope.dist diffoscope.man diffoscopeMinimal diffoscopeMinimal.dist diffoscopeMinimal.man

Result of `nixpkgs-review pr 257426` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
