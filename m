From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trinitycore_{335,434,rolling}: init
Date: Sun, 29 Oct 2023 12:14:19 +0000
Message-ID: <247779.rc1375425690@nixpkgs.nixlore.dev>
In-Reply-To: <247779.rc1286263327@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev> <247779.rc1286263327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779#discussion_r1375425690
X-GitHub-Login: RaitoBezarius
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

The update script is slightly better now.
