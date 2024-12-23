From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Dec 2024 01:49:56 +0000
Message-ID: <197885.c2558746557@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2558746557
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi: rocm toolchain seems to be mostly broken on staging-next ( https://hydra.nixos.org/eval/1810617?filter=rocm&compare=1810613&full=#tabs-still-fail ) due to compiler-rt failing on the compilation of the testing tools  ( https://hydra.nixos.org/build/281942876/nixlog/3 ). Not sure if someone here might want to take a look / has an idea.
might be worth to take a look before staging-next get merged. Test builds should be quite easy as most of the packages are already on the cache.
