From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 11:19:34 +0000
Message-ID: <152840.c1003350001@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003350001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu 30 Dec 2021, Samuel Ainsworth wrote:
> 
> Ah, I wasn't aware that aarch64-darwin was Tier 3 with limited support. They official official packages for aarch64-darwin on the [Downloads page](https://julialang.org/downloads/) which gave me a false sense of hope. That would certainly explain why things are broken upstream.

Yes, they honestly should mark those *much* clearer. Preferably close to the download link.

> I'm also not sure how to best handle this. Should it be marked `broken`? Perhaps it's not even worth packaging it in nixpkgs until it becomes more stable?

Hmm… Not an easy question. I would probably suggest holding the PR and – if you are up for it – engaging with the upstream to see if you can help them in any way. Even if you lack the cycles for that, I suspect that sooner or later it *will* stabilise anyway given the popularity of the platform.
