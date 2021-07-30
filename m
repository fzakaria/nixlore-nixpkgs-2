From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Fri, 30 Jul 2021 20:14:36 +0000
Message-ID: <120858.c890130271@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-890130271
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct entirely.

On Fri, 30 Jul 2021, 22:10 Felix C. Stegerman, ***@***.***>
wrote:

> Could you elaborate on how this "opt-in" works?
>
> Run the interpreter as python3 -O for opt-1 and python3 -OO for opt-2.
> Note things can break.
>
> @SuperSandro2000 <https://github.com/SuperSandro2000> Thanks! But I'm
> still confused about the relation between --enable-optimizations for Python
> itself and optimized bytecode; AFAIK you can use the latter w/o the former.
>
> --enable-optimizations is orthogonal to the bytecode optimizations.
>
> Thanks! That matches what I know.
>
> So do I then understand correctly that when not expliticly using -O (or
> -OO) no bytecode will be used at all?
> And that, because of this, the decision was made to generate the
> (unreproducible) default bytecode after all?
>
> And that making -O the default (somehow) is not an acceptable/workable
> solution?
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-890128354>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ37X4IYAR5QA2YKR6O3T2MBMVANCNFSM43U4EHUA>
> .
>
