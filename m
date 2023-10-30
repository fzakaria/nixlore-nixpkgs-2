From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 30 Oct 2023 08:57:07 +0000
Message-ID: <231951.c1784747961@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1784747961
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM17 has only the basic changes, things like data layout of the target
description are wrong. I'd need to wait LLVM18 if I started working on this
myself.

Le lun. 30 oct. 2023, 09:13, Alyssa Ross ***@***.***> a
écrit :

> I think backporting the Triple commit seems fair, but I don't mind waiting
> for LLVM17 though it's tiring.
>
> Last I remember, LLVM 17 was basically ready I think? Can we push it over
> the line?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1784680100>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRGT6GSLYAZDC2ANLNLYB5ORDAVCNFSM6AAAAAAYBODJ3WVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTOOBUGY4DAMJQGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
