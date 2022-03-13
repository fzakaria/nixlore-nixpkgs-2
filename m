From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit: cuda-memcheck broken
Date: Sun, 13 Mar 2022 05:34:35 +0000
Message-ID: <163739.c1066030457@nixpkgs.nixlore.dev>
In-Reply-To: <163739@nixpkgs.nixlore.dev>
References: <163739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163739#issuecomment-1066030457
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your detailed report @mcwitt! Two things:
* This would make a great test case for my soon-to-be-realized suite of GPU-specific tests of nixpkgs software! See the TODO item in [this thread](https://discourse.nixos.org/t/announcing-the-nixos-cuda-maintainers-team-and-a-call-for-maintainers/18074).
* This should be a relatively straightforward `addOpenGLRunpath` issue to solve. Would be a great first PR for someone interested in contributing! If someone would like to take a stab at this let me know, and I'd be happy to help you figure it out.
