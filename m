From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: build julia_17-bin on aarch64-darwin
Date: Wed, 27 Jul 2022 04:58:06 +0000
Message-ID: <181772.c1196266894@nixpkgs.nixlore.dev>
In-Reply-To: <181772@nixpkgs.nixlore.dev>
References: <181772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181772#issuecomment-1196266894
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 24 Jul 2022, Patrick Stevens wrote:
> 
> Yeah, my Julia knowledge just isn't good enough here, and this is more effort than I'm willing to spend, I'm afraid :( if there were only one failing test, I might have a go, but there are several failing in ways that aren't obvious to me.

Sorry to hear that and the general difficulty mirrors my experience as well (I failed to get Julia to build reliably from source with Nixpkgs after about two months of on-and-off efforts, which is what led to julia-bin and friends).

I will keep this PR in mind and refer to it once the next Mac user comes along and wants to take a stab at getting things to work. My understanding is that the upstream is also unstable in part for aarch64-darwin, so it could also have been that your timing was unfortunate.
