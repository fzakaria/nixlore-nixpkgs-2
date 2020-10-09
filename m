From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: 2.3.1 -> 2.3.2
Date: Fri, 09 Oct 2020 14:38:58 +0000
Message-ID: <99947.r505734906@nixpkgs.nixlore.dev>
In-Reply-To: <99947@nixpkgs.nixlore.dev>
References: <99947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99947#pullrequestreview-505734906
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building with nix-review:
```
$ bean-doctor
Traceback (most recent call last):
  File "/nix/store/9ggb9is831h79xn1dh7zjkp31i7as8ic-python3.8-beancount-2.3.2/bin/.bean-doctor-wrapped", line 6, in <module>
    from beancount.scripts.doctor import main
  File "/nix/store/ysjc3hyc27jwhhqdkbrlflzfri194vss-python3.7-beancount-2.3.2/lib/python3.7/site-packages/beancount/scripts/doctor.py", line 21, in <module>
    from beancount.parser import version
  File "/nix/store/ysjc3hyc27jwhhqdkbrlflzfri194vss-python3.7-beancount-2.3.2/lib/python3.7/site-packages/beancount/parser/version.py", line 11, in <module>
    from beancount.parser import _parser
ImportError: cannot import name '_parser' from 'beancount.parser' (/nix/store/ysjc3hyc27jwhhqdkbrlflzfri194vss-python3.7-beancount-2.3.2/lib/python3.7/site-packages/beancount/parser/__init__.py)
```
I get the same error for other commands.
