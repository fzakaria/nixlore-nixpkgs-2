From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm: version bump via lisp-modules-new
Date: Tue, 10 Jan 2023 22:53:08 +0000
Message-ID: <209405.c1377999359@nixpkgs.nixlore.dev>
In-Reply-To: <209405@nixpkgs.nixlore.dev>
References: <209405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209405#issuecomment-1377999359
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken as-is, I don’t understand how lisp-modules-new works. Installing pkgs.stumpwm with this branch doesn’t actually ship a Common Lisp interpreter, it just places the lisp source into the nix store without /bin/stumpwm existing or sbcl included.

On Tue, Jan 10, 2023, at 4:41 PM, 7c6f434c wrote:
>
>
> Is there any realistic scenario where this wouldn't be an improvement anyway, testing or not?
>
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/209405#issuecomment-1377990155>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/ABCQH4ZHQ67D7KZHOEYVQEDWRXQSPANCNFSM6AAAAAATTVCGHA>.
> You are receiving this because you authored the thread.Message ID: ***@***.***>
>
