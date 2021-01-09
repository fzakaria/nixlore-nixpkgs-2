From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpromhttp: 0.1.1 -> 0.1.3
Date: Sat, 09 Jan 2021 16:17:41 +0000
Message-ID: <108823.c757329249@nixpkgs.nixlore.dev>
In-Reply-To: <108823@nixpkgs.nixlore.dev>
References: <108823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108823#issuecomment-757329249
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, those incompatible types the compiler is complaining about are
actually pointers to equivalent (*) types. Can we let warnings be warnings?
:-)

(*) On most archs.

On Fri, Jan 8, 2021 at 6:23 PM Steve Purcell <notifications@github.com>
wrote:

> What's your take on the failures due to warnings that are promoted to
> errors? Is that something else that needs an upstream fix?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/108823#issuecomment-757080177>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABNMTWPW7TKBGLG5QPD44QDSY64ZTANCNFSM4V3EWRCQ>
> .
>
