From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Wed, 02 Jun 2021 13:28:15 +0000
Message-ID: <125365.c853027875@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-853027875
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh strange, the next comment by jonringer mentions the nix-shell method as
well 😅🤔
but I'll look into that breakpointhook thing

On Wed, Jun 2, 2021, 2:54 PM SCOTT-HAMILTON ***@***.***>
wrote:

> nix-shell -A flutter isn't going to drop you in the build env of flutter.
> It's going to build flutter and drop you in a shell with flutter available,
> as if you would have installed it with nix-env -iA nixpkgs.flutter. To
> enter the build env, you probably would use the breakpointHook cf
> https://discourse.nixos.org/t/debug-a-failed-derivation-with-breakpointhook-and-cntr/8669
> .
>
> That said, I wouldn't use it to fix the patch. First I would see what the
> patch does, then I'd check wether it's needed or not. And if needed, I
> would copy the sources, patch them manually by looking at the broken patch
> and remake the new patch.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-853002206>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AEF3ZHXXQIOOE5M47Y26BI3TQYSYDANCNFSM456QXLJQ>
> .
>
