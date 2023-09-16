From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 18:08:44 +0000
Message-ID: <253711.c1722284672@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1722284672
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        error: undefined variable 'pytestCheckHook'
> 
>        at /home/pbsds/.cache/nixpkgs-review/pr-253711/nixpkgs/pkgs/development/python-modules/ratarmountcore/default.nix:34:25:
> 
>            33|   # the source tarball on PyPI. Even the shipped tests are more of a bug than a foresight.
>            34|   nativeCheckInputs = [ pytestCheckHook zstandard zstd ];
>              |                         ^
>            35|   disabledTestPaths = [
> ```

Fixed
