From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: all compilations fail
Date: Sat, 01 Aug 2020 04:12:23 +0000
Message-ID: <94381.c667465473@nixpkgs.nixlore.dev>
In-Reply-To: <94381@nixpkgs.nixlore.dev>
References: <94381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94381#issuecomment-667465473
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it on my nixos installation with the `nixos-unstable` (which points to the same channel as you are using in your user)  and didn't have an issue.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.11, NixOS, 20.03.2680.c9f5211b769 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2680.c9f5211b769, nixos-hardware"`
 - channels(monoid): `"nixos-unstable-20.09pre236419.a45f68ccac4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Can you try to explicitly choose the nixos-20.09pre236419.a45f68ccac4 channel you use in your user-env and try again with that?

If that doesn't work, please attach an strace.
