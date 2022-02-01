From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Tue, 01 Feb 2022 13:47:47 +0000
Message-ID: <143820.c1026862280@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-1026862280
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other things to speed up building:
- Improve the speed of libstore itself.
- Split up derivations more (with dynamic derivations and recursive nix possibly).
- Use faster compilers, e.g. tinycc, for non-performance-sensitive programs.
- Use mold as a linker.
- Use clang elsewhere.
