From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.writePython2: remove / writers.writePyPy{2,3}: init
Date: Sun, 12 Dec 2021 14:05:00 +0000
Message-ID: <150132.c991904348@nixpkgs.nixlore.dev>
In-Reply-To: <150132@nixpkgs.nixlore.dev>
References: <150132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150132#issuecomment-991904348
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > PR updated, also added writers for PyPy as an alternative for legacy scripts.
> 
> Thanks you. Unfortunately the aliases seem to be messing with `pkgs.tests.writers` somehow. It has probably to do with `writers` being an attrset, but I don't know how to make an alias in this case.

Ah yes, fixed.
