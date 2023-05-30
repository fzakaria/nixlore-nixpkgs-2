From: "isaozler" <isaozler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kode-mono font added
Date: Tue, 30 May 2023 13:28:28 +0000
Message-ID: <234335.c1568438385@nixpkgs.nixlore.dev>
In-Reply-To: <234335@nixpkgs.nixlore.dev>
References: <234335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234335#issuecomment-1568438385
X-GitHub-Login: isaozler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @isaozler I'm getting the following failure when I try to `nix build` `kode-mono` from this branch:
> 
> ```
> $ nix build --no-link --print-out-paths github:/NixOS/nixpkgs?rev=b7e17bee1a6d08f2b357c8cf5f54a7fd7fd4af7f#kode-mono
> error: builder for '/nix/store/85d242dwi87rhq8w01a5wkvqgf8dlr79-kode-mono-1.016.drv' failed with exit code 1;
>        last 10 log lines:
>        > unpacking source archive /nix/store/dkxxp1ry1y3m9475zha7r3amvn94dz8w-source
>        > source root is source
>        > patching sources
>        > configuring
>        > no configure script, doing nothing
>        > building
>        > no Makefile or custom buildPhase, doing nothing
>        > installing
>        > install: missing file operand
>        > Try 'install --help' for more information.
>        For full logs, run 'nix log /nix/store/85d242dwi87rhq8w01a5wkvqgf8dlr79-kode-mono-1.016.drv'.
> ```

This should be fixed, with your help  🙏
