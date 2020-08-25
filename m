From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Tue, 25 Aug 2020 20:39:51 +0000
Message-ID: <95713.c680258225@nixpkgs.nixlore.dev>
In-Reply-To: <95713@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#issuecomment-680258225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer pushed the patch upstream made. Hoping `python3Packages.qiskit-aqua` will build cleanly for you now.

I think i mentioned it somewhere else, but i had to drop the `NIX_BUILD_CORES` to 32 due to other packages having timing issues (bashCompeletion would fail in tests, some meson builds would try to link against objects that don't exist, etc)
