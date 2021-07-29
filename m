From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyairvisual: 5.0.8 -> 5.0.9
Date: Thu, 29 Jul 2021 11:42:03 +0000
Message-ID: <131882.c889047036@nixpkgs.nixlore.dev>
In-Reply-To: <131882@nixpkgs.nixlore.dev>
References: <131882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131882#issuecomment-889047036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test this with home-assistant because python-magic currently fails with 

```
======================================================================
FAIL: test_descriptions (__main__.MagicTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test.py", line 108, in test_descriptions
    self.assert_values(m, {
  File "/build/source/test/test.py", line 53, in assert_values
    self.assertIn(value, expected_value)
AssertionError: 'PDF document, version 1.2, 2 pages' not found in ('PDF document, version 1.2',)

----------------------------------------------------------------------
Ran 16 tests in 0.029s
```

dependency tree: python-magic -> pushbullet -> home-assistant

@mweinelt
