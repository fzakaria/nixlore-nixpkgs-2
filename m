From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autobahn: 20.7.1 -> 20.12.3
Date: Mon, 04 Jan 2021 15:35:04 +0000
Message-ID: <108390.c754045082@nixpkgs.nixlore.dev>
In-Reply-To: <108390@nixpkgs.nixlore.dev>
References: <108390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108390#issuecomment-754045082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The blocker seems to be `lmdb`:
>
> ```
> Executing setuptoolsBuildPhase
> py-lmdb: Using bundled liblmdb with py-lmdb patches; override with LMDB_FORCE_SYSTEM=1 or LMDB_PURE=1.
> sh: /usr/bin/patch: not found
> Traceback (most recent call last):
>   File "nix_run_setup", line 8, in <module>
>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
>   File "setup.py", line 119, in <module>
>     raise Exception('Applying patch failed')
> Exception: Applying patch failed
> ```
I already have a fix for that locally.
