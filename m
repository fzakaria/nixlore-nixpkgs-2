From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: 0.5.0 -> 0.6.1
Date: Sat, 23 Oct 2021 15:29:58 +0000
Message-ID: <142596.c950168875@nixpkgs.nixlore.dev>
In-Reply-To: <142596@nixpkgs.nixlore.dev>
References: <142596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142596#issuecomment-950168875
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `meta.platforms` seems omitted. Is there a reason to prevent it from entering the binary cache?
> 
> None that I know of

Just found that `meta.platforms` is automatically set to all the platforms available by `buildGoModule`. It is then safe to omit.
