From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add openssl to fhsenv
Date: Thu, 06 Jul 2023 09:30:29 +0000
Message-ID: <241784.c1623330093@nixpkgs.nixlore.dev>
In-Reply-To: <241784@nixpkgs.nixlore.dev>
References: <241784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241784#issuecomment-1623330093
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, Loop Hero is made with GameMaker.
I tested another GameMaker game (Undertale), but it needs none of these dependencies to work.
EDIT: Whoops, only if I launch it from Steam. Trying to `steam-run` it directly causes:
```
error while loading shared libraries: libcrypto.so.1.0.0: cannot open shared object file: No such file or directory
```
