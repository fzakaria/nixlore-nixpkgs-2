From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 21:55:17 +0000
Message-ID: <218265.c1448975846@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1448975846
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps the easiest refactor would be to replace the toml with nix and the nix points to the stdenv versions themselves? also, in terms of documentation, when exactly should one use `cudaPackages.(naming-is-hard)Stdenv` in place of `stdenv`? I'm guessing whenever building CUDA-related code. Is it also necessary in code that links against CUDA-y shared libraries, etc?
