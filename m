From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Tue, 25 May 2021 20:23:49 +0000
Message-ID: <124416.c848234660@nixpkgs.nixlore.dev>
In-Reply-To: <124416@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#issuecomment-848234660
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another person (preferably on an Intel CPU) should reproduce the Python build (twice)

I built f0430aab956 with `nix-build -A python3 -I nixpkgs=/home/aengelen/nixpkgs-r13y --option sandbox true --check --keep-failed` and that successfully produced /nix/store/5hdg7s35lgvndaii8jigi1b2mjhrwl11-python3-3.8.9 with an Intel i9-9980HK. `nix-hash /nix/store/5hdg7s35lgvndaii8jigi1b2mjhrwl11-python3-3.8.9` yields `879718710e16b22c4f2f0974e5f17cf1`
