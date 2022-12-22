From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 22 Dec 2022 13:07:24 +0000
Message-ID: <202526.c1362816749@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1362816749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For compiling gcc-11:
> > nixos-unstable: 30m 30s
> > nixos-unstable-simd with march skylake: 35m 45s
> 
> Maybe I'm being stupid, but these numbers sound like slow-down, not speed-up.

Compilation times may be slower for some packages, I'd be interested in the compile times of what that gcc compiles
