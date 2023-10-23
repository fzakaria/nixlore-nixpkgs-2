From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mkdocs-minify: 0.6.3 -> 0.7.1
Date: Mon, 23 Oct 2023 17:15:01 +0000
Message-ID: <251931.c1775652053@nixpkgs.nixlore.dev>
In-Reply-To: <251931@nixpkgs.nixlore.dev>
References: <251931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251931#issuecomment-1775652053
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting some failures on
```
> FAILED tests/test_basic.py::test_build_no_extras - AssertionError: assert '468e45e1d823...6a9935800c135' == '544b92316ee6...08...
       > FAILED tests/test_basic.py::test_build_with_extras - AssertionError: assert 'b164f41214bc...f4b0badb92ec1' == 'c102275d47fb...f6...
       > FAILED tests/test_basic.py::test_build_cache_safe - AssertionError: assert '6ae88614660e...a9be2bcc6e322' == '315459f1b231...bf...
       > FAILED tests/test_basic.py::test_build_cache_safe_minified - AssertionError: assert '24ebe2595698...8bd4f6d8c5f85' == '4e4abcfcf21f...34...
```
on linux-x86_64
@tfc should we just disable those ?
