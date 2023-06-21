From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Wed, 21 Jun 2023 13:17:17 +0000
Message-ID: <234034.c1600819705@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1600819705
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, it is almost a perfect refactor, but if the purpose is to
backport it to reuse it in another backport, I agree that it could be a bit
dangerous.

Le mer. 21 juin 2023 à 14:40, Alyssa Ross ***@***.***> a
écrit :

> > Is there a chance we can backport this to 23.05? It doesn't really
> change anything in a backwards-incompatible manner.
>
> I'd be very nervous, given how many regressions lots of the other recent
> qemu-vm work has ended up with.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1600761566>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRA6QFRC2RYTEEAWRITXMLTUFANCNFSM6AAAAAAYPEXSXU>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
