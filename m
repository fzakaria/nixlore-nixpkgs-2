From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 31 Jul 2022 08:57:57 +0000
Message-ID: <181819.c1200381789@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1200381789
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When opening bottles:
>
> ```
> 09:15:04 (ERROR) Data file not found. Creating new one. 
> Traceback (most recent call last):
>   File "/nix/store/kc476h2v5b698jmh2wr9xsxiwnh7yka8-bottles-2022.7.28-brescia-1/bin/.bottles-wrapped", line 44, in <module>
>     from bottles import main
>   File "/nix/store/kc476h2v5b698jmh2wr9xsxiwnh7yka8-bottles-2022.7.28-brescia-1/share/bottles/bottles/main.py", line 37, in <module>
>     from bottles.window import MainWindow
>   File "/nix/store/kc476h2v5b698jmh2wr9xsxiwnh7yka8-bottles-2022.7.28-brescia-1/share/bottles/bottles/window.py", line 33, in <module>
>     from bottles.backend.managers.manager import Manager
>   File "/nix/store/kc476h2v5b698jmh2wr9xsxiwnh7yka8-bottles-2022.7.28-brescia-1/share/bottles/bottles/backend/managers/manager.py", line 41, in <module>
>     from bottles.backend.managers.versioning import VersioningManager
>   File "/nix/store/kc476h2v5b698jmh2wr9xsxiwnh7yka8-bottles-2022.7.28-brescia-1/share/bottles/bottles/backend/managers/versioning.py", line 27, in <module>
>     from fvs.repo import FVSRepo
>   File "/nix/store/2x369f5zs8x03yq8fdm7r2sa2l0g2mwh-python3.9-fvs-0.3.4/lib/python3.9/site-packages/fvs/repo.py", line 3, in <module>
>     import orjson
>   File "/nix/store/sq3v4rin6ijyw86zbnfk021a17sm5m8w-python3.9-orjson-3.7.8/lib/python3.9/site-packages/orjson/__init__.py", line 1, in <module>
>     from .orjson import *
> ModuleNotFoundError: No module named 'orjson.orjson'
> ```
>
> And bottles [2022.7.28-brescia-2](https://github.com/bottlesdevs/Bottles/releases/tag/2022.7.28-brescia-2) just got released

Just did a quick install (removing `.local/share/bottles`) and it works, did you open with existing config?

EDIT: LOL will try to build it :P
