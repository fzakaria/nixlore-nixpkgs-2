From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.django_4: 4.0.7 -> 4.1
Date: Sun, 07 Aug 2022 20:01:31 +0000
Message-ID: <185536.c1207475467@nixpkgs.nixlore.dev>
In-Reply-To: <185536@nixpkgs.nixlore.dev>
References: <185536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185536#issuecomment-1207475467
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64
```
builder for '/nix/store/pkm32y09ya8r2bdqyqv8kjhnsaxbxjli-python3.10-django-js-asset-unstable-2021-06-07.drv' failed with exit code 1; last 10 log lines:
      self.assertInHTML(
    File "/nix/store/5iacqddfwif3ww9gxf82ccl2yhj2jxn1-python3.10-Django-4.1/lib/python3.10/site-packages/django/test/testcases.py", line 1066, in assertInHTML
      self.assertTrue(
  AssertionError: False is not true : Couldn't find '<link href="/static/app/print.css" media="print" rel="stylesheet" type="text/css">' in response

  ----------------------------------------------------------------------
  Ran 5 tests in 0.006s

  FAILED (failures=2)
  Destroying test database for alias 'default'...
```
```
builder for '/nix/store/k3xcjw6f7ibwjajp20n6adxklnwkgynp-python3.10-diskcache-5.4.0.drv' failed with exit code 1; last 10 log lines:
  tests/test_djangocache.py:873: AttributeError
  =============================== warnings summary ===============================
  ../../nix/store/5iacqddfwif3ww9gxf82ccl2yhj2jxn1-python3.10-Django-4.1/lib/python3.10/site-packages/django/conf/__init__.py:240: 12 warnings
    /nix/store/5iacqddfwif3ww9gxf82ccl2yhj2jxn1-python3.10-Django-4.1/lib/python3.10/site-packages/django/conf/__init__.py:240: RemovedInDjango50Warning: The USE_L10N setting is deprecated. Starting with Django 5.0, localized formatting of data will always be enabled. For example Django will display numbers and dates using the format of the current locale.
      warnings.warn(USE_L10N_DEPRECATED_MSG, RemovedInDjango50Warning)

  -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_djangocache.py::DiskCacheTests::test_cache_write_unpicklable_object
  ================= 1 failed, 236 passed, 12 warnings in 15.59s ==================
```
