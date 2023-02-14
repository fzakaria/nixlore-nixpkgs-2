From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Tue, 14 Feb 2023 05:33:52 +0000
Message-ID: <214524.c1429146888@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1429146888
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying that patch and rebuilding `libcxx` locally seems to fix the issue; I'll open a PR (and add regression tests for this) shortly.
