From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx11: require-big-parallel
Date: Sat, 20 Nov 2021 20:53:31 +0000
Message-ID: <146654.c974709943@nixpkgs.nixlore.dev>
In-Reply-To: <146654@nixpkgs.nixlore.dev>
References: <146654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146654#issuecomment-974709943
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is linked to the same issue I'm having locally - I updated my channels, nix downloaded the sources for openjdk-11, but it's attempt to compile it failed because it ran out of memory on compiling the openjfx11 module.

I think I have to wait for this build to complete before I can just download the pre-compiled binary instead: https://hydra.nixos.org/build/158945432#tabs-summary
