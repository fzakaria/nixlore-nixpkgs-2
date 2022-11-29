From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Tue, 29 Nov 2022 10:42:50 +0000
Message-ID: <203417.c1330430410@nixpkgs.nixlore.dev>
In-Reply-To: <203417@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#issuecomment-1330430410
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Have you ran into abseil-cpp configuration issue yet? That's what I saw on darwin in #192123, but wasn't able to figure out how to correctly patch the vendored dep in bazel.
> 
> @veprbl No. Did you build on `aarch64-darwin` or `x86_64-darwin`?

On x86_64, but it's an issue with building with our clang, probably.
