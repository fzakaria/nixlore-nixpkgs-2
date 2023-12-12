From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_*.clang-unwrapped: make scan-build work
Date: Tue, 12 Dec 2023 14:04:03 +0000
Message-ID: <144302.c1852100347@nixpkgs.nixlore.dev>
In-Reply-To: <144302@nixpkgs.nixlore.dev>
References: <144302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144302#issuecomment-1852100347
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had much of a look, but please no unpatched shebangs — it would make it not run in the Nix sandbox, where there's no /usr/bin/env.
