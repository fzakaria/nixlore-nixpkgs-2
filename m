From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.update-nix-fetchgit fixes
Date: Fri, 06 Nov 2020 16:06:52 +0000
Message-ID: <102997.c723161251@nixpkgs.nixlore.dev>
In-Reply-To: <102997@nixpkgs.nixlore.dev>
References: <102997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102997#issuecomment-723161251
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I assumed it would fail at compile time.

Might be sufficient to disable tests instead.

I initially wrote it without allow inconsistent, but it was 3 or 4 extra
lines of overrides in overrides.

On Sat, Nov 7, 2020, 12:03 AM Peter Simons <notifications@github.com> wrote:

> I would prefer if we avoid use of allowInconsistentDependencies in Nixpkgs
> at all costs. This "feature" is a dangerous hack that's very likely to
> produce broken binaries.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/102997#issuecomment-723159468>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXBBNFDSFGM6GB746FTSOQM6DANCNFSM4TMJKIOA>
> .
>
