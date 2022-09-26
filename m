From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3-credentials: 0.13 -> 0.14
Date: Mon, 26 Sep 2022 12:15:46 +0000
Message-ID: <191420.c1257942644@nixpkgs.nixlore.dev>
In-Reply-To: <191420@nixpkgs.nixlore.dev>
References: <191420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191420#issuecomment-1257942644
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/yizgc48718wwbll3adxbmszx7x0n9yv5-python3.10-s3-credentials-0.14.drv' failed with exit code 4;
       last 10 log lines:
       > pythonRemoveBinBytecodePhase
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: s3_credentials
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/conftest.py:5: in <module>
       >     from moto import mock_s3
       > E   ModuleNotFoundError: No module named 'moto'
```
