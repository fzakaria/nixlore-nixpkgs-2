From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Wed, 07 Sep 2022 18:24:03 +0000
Message-ID: <189714.c1239729262@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1239729262
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope that hooks keep working as is, but that we have a makePhase builder
where you are more explicit with the ordering. In time I hope all hooks
would migrate to this.

On Wed, 7 Sept 2022, 17:52 Robert Hensing, ***@***.***> wrote:

> We could see a hook as a one-off phase with a *before* and *after* to put
> it in the correct place. We might even treat the existing hooks that way
> with some adapter code. You can then order hooks with the same functions
> that order phases.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1239577456>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3ZZKXN4L7TGWRPGSG3V5C22PANCNFSM6AAAAAAQEJN6IA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
