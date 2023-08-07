From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trinitycore_{335,434,rolling}: init
Date: Mon, 07 Aug 2023 18:37:12 +0000
Message-ID: <247779.rc1286263327@nixpkgs.nixlore.dev>
In-Reply-To: <247779.patch.0e7422ac34ba@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev> <247779.patch.0e7422ac34ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779#discussion_r1286263327
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trinitycore/update.py b/pkgs/servers/trinitycore/update.py
> @@ -0,0 +1,24 @@
> [...]
> +from subprocess import run, PIPE
> +import fileinput
> +import json
> +import re
> +
> +
> +owner = "vmangos"
> +repo = "core"

This is obviously the wrong incomplete update script, but we really should have one, given that we require the commit rev to embed into the binaries.
