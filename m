From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Tue, 03 Oct 2023 19:19:34 +0000
Message-ID: <257728.c1745578448@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1745578448
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These changes leads to a chrome crash for me. With 4.8 atleast chrome was starting successfully, but hitting the linked bug.

Care to post a MWE that triggers this bug? Also post on which arch you encounter this crash. On `aarch64-darwin` the following example works.
```python
#!/usr/bin/env python3

from selenium import webdriver

driver = webdriver.Chrome()
driver.get("https://nixos.org")
print(driver.title)
driver.close()
```
