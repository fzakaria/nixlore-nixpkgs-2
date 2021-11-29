From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin PyChromecast to 9.4.0
Date: Mon, 29 Nov 2021 13:37:54 +0000
Message-ID: <147832.c981642346@nixpkgs.nixlore.dev>
In-Reply-To: <147832@nixpkgs.nixlore.dev>
References: <147832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147832#issuecomment-981642346
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/i26x4dnw8ag9c4zfyx4v6agvr4hf5lkx-python3.9-aiohttp-wsgi-0.9.1.drv' failed with exit code 1;
       last 10 log lines:
       >     body_iterable = application(environ, start_response)
       >   File "/build/source/tests/test_environ.py", line 13, in do_environ_application
       >     func(environ)
       >   File "/build/source/tests/test_environ.py", line 23, in assert_environ
       >     assert environ["CONTENT_TYPE"] == ""
       > AssertionError: assert 'application/octet-stream' == ''
       >   + application/octet-stream
       > =========================== short test summary info ============================
       > FAILED tests/test_environ.py::EnvironTest::testEnviron - AssertionError: 500 ...
       > ========================= 1 failed, 21 passed in 0.67s =========================
       For full logs, run 'nix log /nix/store/i26x4dnw8ag9c4zfyx4v6agvr4hf5lkx-python3.9-aiohttp-wsgi-0.9.1.drv'.
````
