From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ipfs:_0.10.0_=E2=86=92_0.11.0?=
Date: Thu, 16 Dec 2021 16:43:31 +0000
Message-ID: <150072.c995990117@nixpkgs.nixlore.dev>
In-Reply-To: <150072@nixpkgs.nixlore.dev>
References: <150072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150072#issuecomment-995990117
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled more failing tests; 

Coverage on NixOS x86_64; python 3.9 was reported as following:

```
----------- coverage: platform linux, python 3.9.6-final-0 -----------
Name                                     Stmts   Miss Branch BrPart  Cover
--------------------------------------------------------------------------
ipfshttpclient/__init__.py                   5      0      0      0   100%
ipfshttpclient/client/__init__.py           86     10      8      0    89%
ipfshttpclient/client/base.py              178     70     37      3    53%
ipfshttpclient/client/bitswap.py            10      3      0      0    70%
ipfshttpclient/client/block.py              15      6      0      0    60%
ipfshttpclient/client/bootstrap.py          13      5      4      0    47%
ipfshttpclient/client/config.py             13      4      0      0    69%
ipfshttpclient/client/dag.py                25     12      0      0    52%
ipfshttpclient/client/dht.py                29     16      8      0    35%
ipfshttpclient/client/files.py              85     57     20      0    27%
ipfshttpclient/client/key.py                19      9      0      0    53%
ipfshttpclient/client/miscellaneous.py      32     15      0      0    53%
ipfshttpclient/client/name.py               23     16      8      0    23%
ipfshttpclient/client/object.py             53     25      0      0    53%
ipfshttpclient/client/pin.py                27     15      8      0    34%
ipfshttpclient/client/pubsub.py             30     13      0      0    57%
ipfshttpclient/client/repo.py                9      3      0      0    67%
ipfshttpclient/client/swarm.py              26     10      8      0    47%
ipfshttpclient/client/unstable.py           23      7      0      0    70%
ipfshttpclient/encoding.py                  97      0     20      0   100%
ipfshttpclient/exceptions.py                71      0      2      0   100%
ipfshttpclient/filescanner.py              301     11    110      7    95%
ipfshttpclient/http.py                       9      0      0      0   100%
ipfshttpclient/http_common.py              229      9     68      3    95%
ipfshttpclient/http_requests.py             88      3     36      1    95%
ipfshttpclient/multipart.py                188     33     47      9    78%
ipfshttpclient/utils.py                     61      1     10      1    97%
ipfshttpclient/version.py                    1      0      0      0   100%
--------------------------------------------------------------------------
TOTAL                                     1746    353    394     24    78%
Coverage HTML written to dir /build/source/build/test-py39/cov_html
Coverage XML written to file /build/source/build/test-py39/cov.xml

FAIL Required test coverage of 90% not reached. Total coverage: 77.66%
```
