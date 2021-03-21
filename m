From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.iaqualink: init at 0.4.0
Date: Sun, 21 Mar 2021 00:22:39 +0000
Message-ID: <117013.c803489902@nixpkgs.nixlore.dev>
In-Reply-To: <117013@nixpkgs.nixlore.dev>
References: <117013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117013#issuecomment-803489902
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely due to the version mismatch: `0.3.4` vs `0.4.0`.

https://github.com/flz/iaqualink-py/blob/v0.3.4/src/iaqualink/__init__.py
https://github.com/flz/iaqualink-py/blob/v0.4.0/src/iaqualink/__init__.py
```
_______ ERROR collecting tests/components/iaqualink/test_config_flow.py ________
ImportError while importing test module '/build/source/tests/components/iaqualink/test_config_flow.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/components/iaqualink/test_config_flow.py:7: in <module>
    from homeassistant.components.iaqualink import config_flow
homeassistant/components/iaqualink/__init__.py:8: in <module>
    from iaqualink import (
E   ImportError: cannot import name 'AqualinkBinarySensor' from 'iaqualink' (/nix/store/f4y8h2c176na5cvv9xx4698nfr90zndp-python3.8-iaqualink-0.4.0/lib/python3.8/site-packages/iaqualink/__init__.py)
```
