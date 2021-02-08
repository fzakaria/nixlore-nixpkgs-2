From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.4.0
Date: Mon, 08 Feb 2021 15:07:23 +0000
Message-ID: <112381.rc572120053@nixpkgs.nixlore.dev>
In-Reply-To: <112381.patch.a56bc4a996c9@nixpkgs.nixlore.dev>
References: <112381@nixpkgs.nixlore.dev> <112381.patch.a56bc4a996c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112381#discussion_r572120053
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httpie/strip-venv.patch b/pkgs/tools/networking/httpie/strip-venv.patch
> @@ -1,19 +1,22 @@
> [...]
> + # TODO: simplify by using the Python API instead of a subprocess
> + #       then we wont’t need the paths.
>  -VENV_BIN = Path(__file__).parent.parent / 'venv/bin'
>  -VENV_PYTHON = VENV_BIN / 'python'
>  -VENV_RST2PSEUDOXML = VENV_BIN / 'rst2pseudoxml.py'
>  +VENV_PYTHON = 'python'
> -+VENV_RST2PSEUDOXML = 'rst2pseudoxml.py'
> ++VENV_RST2PSEUDOXML = 'rst2pseudoxml.p'

Typo?

```text
'rst2pseudoxml.p'
```

or not as there are no errors in the log.
