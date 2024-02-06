From: "rupurt" <rupurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Tue, 06 Feb 2024 07:43:21 +0000
Message-ID: <248547.c1928944486@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1928944486
X-GitHub-Login: rupurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a complete game changer for Python and numerical computing on Nix. It fixes many of the required workarounds for an impure `mkShell` to create a "regular" Python/Linux development environment supporting `venv`, especially if you use any Python packages that depend on `libstdc++.so.6`!
