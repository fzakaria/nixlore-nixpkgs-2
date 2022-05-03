From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Fix sed incompatibility on Darwin
Date: Tue, 03 May 2022 10:59:56 +0000
Message-ID: <163989.c1115971579@nixpkgs.nixlore.dev>
In-Reply-To: <163989@nixpkgs.nixlore.dev>
References: <163989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163989#issuecomment-1115971579
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on Darwin CI, but 3 runs succeed on my Darwin machine. Maybe the tests in general are abit flaky?

```console
       > FAILED targets:
       > - runnable/test15779.d
       > make: *** [Makefile:208: run_all_tests] Error 1
```
