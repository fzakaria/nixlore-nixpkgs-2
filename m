From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 29 Dec 2021 10:20:35 +0000
Message-ID: <149731.rc776253146@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc775227762@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc775227762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r776253146
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,328 @@
> [...]
> +import pprint
> +import subprocess
> +import sys
> +
> +
> +
> +@contextmanager
> +def open_elf(path):

The `path` argument actually has type `Path`
