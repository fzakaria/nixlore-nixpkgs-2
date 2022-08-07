From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Sun, 07 Aug 2022 19:41:56 +0000
Message-ID: <185430.rc939713942@nixpkgs.nixlore.dev>
In-Reply-To: <185430.rc939593830@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.rc939593830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r939713942
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1270,6 +1270,7 @@ are used in `buildPythonPackage`.
>    with the `pipInstallHook`.
>  - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
>    See [example usage](#using-pythonrelaxdepshook).
> +- `unittestCheckHook` will run tests with `python -m unittest discover`.

Had a go at it, let me know what you think.
