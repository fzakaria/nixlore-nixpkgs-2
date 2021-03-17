From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Wed, 17 Mar 2021 00:49:18 +0000
Message-ID: <115167.c800710931@nixpkgs.nixlore.dev>
In-Reply-To: <115167@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#issuecomment-800710931
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit works on both `x86_64` and `aarch64`. Tested by building `lapack` on both, which builds `gfortran` and stresses the `as` usage.
