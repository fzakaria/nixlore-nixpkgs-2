From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipfshttpclient: 0.4.2.post1 -> 0.7.0, rename from ipfsapi
Date: Tue, 06 Apr 2021 08:29:18 +0000
Message-ID: <115984.c813935253@nixpkgs.nixlore.dev>
In-Reply-To: <115984@nixpkgs.nixlore.dev>
References: <115984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115984#issuecomment-813935253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

13 tests fail with 

```
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

tests_content = '\n    import pytest\n\n    @pytest.mark.run(order=-1)\n    class TestLast(object):\n\n        def test_1(self): pass\....run(order=-2)\n    class TestFirst(object):\n\n        def test_4(self): pass\n\n        def test_5(self): pass\n    '

    def _item_names_for(tests_content):
        # some strange code to extract sorted items
        items = testdir.getitems(tests_content)
>       hook = testdir.config.hook
E       AttributeError: 'Testdir' object has no attribute 'config'

/build/source/tests/test_ordering.py:15: AttributeError
----------------------------- Captured stdout call -----------------------------
```
