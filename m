From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: compile on Linux and Darwin.
Date: Wed, 10 Jul 2024 03:44:04 +0000
Message-ID: <214797.c2219485689@nixpkgs.nixlore.dev>
In-Reply-To: <214797@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797#issuecomment-2219485689
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know - I think a big problem is that clang and bazel on nixos don't work together well, but since I don't have a Mac, I don't fully understand what is broken.

Suspicion is, that #216047 and #150655 might have something to do with it.

I guess a good start for you would be to `nix-build -A verible` and see what happens.
