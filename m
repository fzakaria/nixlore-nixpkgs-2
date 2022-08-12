From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.w3lib: 1.22.0 -> 2.0.1
Date: Fri, 12 Aug 2022 21:42:14 +0000
Message-ID: <186210.c1213540689@nixpkgs.nixlore.dev>
In-Reply-To: <186210@nixpkgs.nixlore.dev>
References: <186210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186210#issuecomment-1213540689
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issues on linux

```
builder for '/nix/store/c096b480ala2b91h4645r4bfqdyp0mcx-python3.9-scrapy-2.6.2.drv' failed with exit code 1; last 10 log lines:

  tests/test_utils_response.py::ResponseUtilsTest::test_response_httprepr
    /build/Scrapy-2.6.2/tests/test_utils_response.py:25: ScrapyDeprecationWarning: Call to deprecated function response_httprepr.
      self.assertEqual(response_httprepr(r1), b'HTTP/1.1 6666 \r\nContent-Type: text/html\r\n\r\nSome body')

  -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_crawler.py::CrawlerProcessSubprocess::test_ipv6_default_name_resolver
  FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method
  = 2 failed, 2432 passed, 282 skipped, 88 deselected, 18 xfailed, 213 warnings in 473.28s (0:07:53) =
```
