From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Tue, 30 Nov 2021 17:30:16 +0000
Message-ID: <141959.c982858717@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-982858717
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting `error: a 'i686-linux' with features {} is required to build '/nix/store/xds3y616a8apx3y36s2dzsxx5qzdpdyf-builder.pl.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}`

But it looks like `git bisect` borked? I assumed it was right because this is also a cross-compiling thing, but the commit before this also fails... I'll investigate further
