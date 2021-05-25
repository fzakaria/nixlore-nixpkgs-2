From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 90.0.4430.212 -> 91.0.4472.77
Date: Tue, 25 May 2021 20:06:04 +0000
Message-ID: <124421.c848223986@nixpkgs.nixlore.dev>
In-Reply-To: <124421@nixpkgs.nixlore.dev>
References: <124421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124421#issuecomment-848223986
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A nixosTests.chromium` succeeded (I could reuse my `chromiumBeta` build, which is identical).

cc @danielfullmer: I plan on merging this one as soon as CI finishes to get it faster in the cache but feel free to do some manual testing if you have time.
