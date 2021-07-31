From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: 1.1.3 -> 1.3.1 and make usable
Date: Sat, 31 Jul 2021 17:36:58 +0000
Message-ID: <132231.c890380406@nixpkgs.nixlore.dev>
In-Reply-To: <132231@nixpkgs.nixlore.dev>
References: <132231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132231#issuecomment-890380406
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add the failing path to `disabledTestPaths`

```
tests/unit/test_dockerlocalfileapi.py ..........                         [ 21%]
tests/unit/test_elfpatcher.py ..................                         [ 25%]
tests/unit/test_execenginecommon.py ...........................          [ 32%]
tests/unit/test_executionmode.py ....                                    [ 33%]
tests/unit/test_fakechroot.py ....F.....                                 [ 36%]
tests/unit/test_filebind.py ........                                     [ 38%]
tests/unit/test_fileutil.py .....................................        [ 47%]
tests/unit/test_geturl.py ........                                       [ 49%]
```
