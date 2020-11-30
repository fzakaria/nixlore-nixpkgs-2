From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pylibacl: 0.5.4 -> 0.6.0
Date: Mon, 30 Nov 2020 15:21:12 +0000
Message-ID: <105428.c735851360@nixpkgs.nixlore.dev>
In-Reply-To: <105428@nixpkgs.nixlore.dev>
References: <105428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105428#issuecomment-735851360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python38Packages.git-annex-adapter:

```
======================================================================
FAIL: test_process_annex_metadata_batch (tests.test_process.TestProcessOnEmptyAnnex)
Process should be able to read one line
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_process.py", line 191, in test_process_annex_metadata_batch
    self.assertEqual(line, ('{'
AssertionError: '{"co[39 chars]rue,"input":["{\\"key\\":\\"SHA256E-s0--0\\"}"[44 chars]:{}}' != '{"co[39 chars]rue,"key":"SHA256E-s0--0","file":null,"fields":{}}'
- {"command":"metadata","note":"","success":true,"input":["{\"key\":\"SHA256E-s0--0\"}"],"key":"SHA256E-s0--0","file":null,"fields":{}}
?                                                 ----------------------------------------
+ {"command":"metadata","note":"","success":true,"key":"SHA256E-s0--0","file":null,"fields":{}}


----------------------------------------------------------------------
```
