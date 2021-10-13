From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.cirq-core: 0.11.0 -> 0.12.0
Date: Wed, 13 Oct 2021 11:29:29 +0000
Message-ID: <138502.c942204720@nixpkgs.nixlore.dev>
In-Reply-To: <138502@nixpkgs.nixlore.dev>
References: <138502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138502#issuecomment-942204720
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally on x86-64 the tests of `rpcq` are passing for me without failures.

```bash
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
rootdir: /build/source
plugins: asyncio-0.15.1
collected 34 items                                                             

rpcq/test/test_auth.py ..............                                    [ 41%]
rpcq/test/test_base.py ..                                                [ 47%]
rpcq/test/test_rpc.py .............                                      [ 85%]
rpcq/test/test_spec.py .....                                             [100%]

============================= 34 passed in 12.14s ==============================
````
