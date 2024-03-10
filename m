From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 10 Mar 2024 14:20:47 +0000
Message-ID: <248547.c1987249268@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987249268
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that RT_RPATH is a better solution. This PR is good but it does not
solve the problem where LD_LIBRARY_PATH behaves differently between Mac and
Linux.

On Sun, Mar 10, 2024 at 6:18 AM Jeff Hykin ***@***.***> wrote:

> So, yes, the order from your edited comment is mostly correct
>
> Yeah sorry for editing a bunch. I realized a bunch of things immediately
> after posting.
>
> Except for the RT_RPATH bit
>
> Oh is RT_RPATH evaluated before $LD_PRELOAD? That would actually be really
> good news for me.
>
> which is also deprecated AFAIK
>
> The docs still say that, but I'm someone who hopes RPATH gets
> un-deprecated. I really want to be able to make binaries that are immune to
> ENV changes.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987227270>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAES3OQSCOIOVXVMKVOTTULYXRTSRAVCNFSM6AAAAAA3NA4XXWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSOBXGIZDOMRXGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
