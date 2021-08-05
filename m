From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Thu, 05 Aug 2021 07:11:26 +0000
Message-ID: <132610.c893222689@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-893222689
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peppy 
> The check your have bypassed is currently intended to avoid compatibility issues primarily. Because you have set it to a constant, old clients could connect to incompatible server components.
> The hash you used was outdated, causing reports to our end of things not working.

If so we can simply update that hash every time when updating the game. But you still don't like it, yes?

IMO, the "temper detection" will barely do anything other than keeping honest players from compiling source code themselves. (which makes me more concern about the "pre-built" binaries.)
- Cheaters can still simply bypass it in anyway including modifying your binary, hooking filesystem or even kernel, no matter if that hash check exists.
- Cheating can always be detected by human players from game replays, no matter if that hash check exists.

Anyways, I cannot trust any "pre-built" binaries unless I (and everyone, for nixpkgs) can reproduce it themselves. I'm glad to see you can also helps us and other package collection to achieve this goal by more documentations for the reproducible building process.

Another remind: `osu-lazer`is currently not built on nixpkgs' building platform (Hydra). The nix files here are just recipes for users themselves to build for their own, quite like what AUR (Arch User Repository) did.
