From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Fri, 31 Mar 2023 14:59:52 +0000
Message-ID: <223664.c1492068314@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1492068314
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyhow, I was assuming that you were commenting build failures with JAX as opposed to runtime libstdc++ failures!

Gotcha! I was referring to `python3Packages.jax` (the python wrapper) which has been failing in CI due to libstdc++ mismatches. At the same time, `python3Packages.jaxlib` has indeed been succeeding to build
