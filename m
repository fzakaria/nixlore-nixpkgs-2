From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Wed, 01 Mar 2023 16:00:43 +0000
Message-ID: <218265.c1450396076@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1450396076
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that overriding `buildPythonPackage`'s `stdenv` was irrelevant after all. OTOH, it's more consistent that as many tf's dependencies as possible use the same toolchain, I suggest (totally not because I'm lazy) we just merge it this way and see how we survive the next gcc major release
