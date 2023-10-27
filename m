From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Fri, 27 Oct 2023 15:11:37 +0000
Message-ID: <248777.c1783082323@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1783082323
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RPATH is deprecated.

Le ven. 27 oct. 2023, 17:05, Yang, Bo ***@***.***> a écrit :

> I'd recommend sending an email explaining the whole problem and situation
> and trying to convince them of re-introducing something like RPATH (not
> RUNPATH).
>
> It's the nix community's decision to use RUNPATH instead of RPATH. GNU's
> dynamic linker supports both.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1783072680>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRD2F23BTAQQTST225TYBPETLAVCNFSM6AAAAAA3OEXVLCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTOOBTGA3TENRYGA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
