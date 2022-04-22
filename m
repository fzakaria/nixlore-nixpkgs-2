From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2022-03-16 -> unstable-2022-05-04
Date: Fri, 22 Apr 2022 11:57:28 +0000
Message-ID: <167195.c1106442271@nixpkgs.nixlore.dev>
In-Reply-To: <167195@nixpkgs.nixlore.dev>
References: <167195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167195#issuecomment-1106442271
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There haven't been any changes to `invidious.lsquic` or `invidious.lsquic.boringssl` in a while and I successfully built it on x86_64-linux and aarch64-linux.

Also `nix-build --check -A invidious.lsquic.boringssl` and `nix-build --check -A invidious.lsquic` are successful.
