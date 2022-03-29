From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.click: 8.0.4 -> 8.1.0
Date: Tue, 29 Mar 2022 16:18:43 +0000
Message-ID: <166261.r924898361@nixpkgs.nixlore.dev>
In-Reply-To: <166261@nixpkgs.nixlore.dev>
References: <166261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166261#pullrequestreview-924898361
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in black
```
________________________ BlackTestCase.test_shhh_click _________________________

self = <tests.test_black.BlackTestCase testMethod=test_shhh_click>

    def test_shhh_click(self) -> None:
        try:
>           from click import _unicodefun
E           ImportError: cannot import name '_unicodefun' from 'click' (/nix/store/ziz25vmkxp9srsnzfh7xyrnlcvjxvcag-python3.9-click-8.1.0/lib/python3.9/site-packages/click/__init__.py)
```
