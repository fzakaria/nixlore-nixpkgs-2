From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: expose if built with ld.gold
Date: Wed, 04 Aug 2021 10:30:35 +0000
Message-ID: <132538.c892548479@nixpkgs.nixlore.dev>
In-Reply-To: <132538@nixpkgs.nixlore.dev>
References: <132538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132538#issuecomment-892548479
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure `LD` refers to the build linker here, maybe @expipiplus1 or @Ericson2314 can confirm this? What confuses me here is the use of `targetPlatform`, maybe it was a bit overeager?

Maybe we should be more eager to use gold here anyways, since it likely speeds up linking?!
