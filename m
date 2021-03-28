From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: prefer default extraConfig from ccacheWrapper
Date: Sun, 28 Mar 2021 16:15:23 +0000
Message-ID: <108594.c808918654@nixpkgs.nixlore.dev>
In-Reply-To: <108594@nixpkgs.nixlore.dev>
References: <108594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108594#issuecomment-808918654
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.2.1 test.multi_arch fails on darwin, with:

```
/tmp/nix-build-ccache-4.2.1.drv-0/source/test/run: line 342: compgen: command not found
Running test suite multi_arch/tmp/nix-build-ccache-4.2.1.drv-0/source/test/run: line 342: compgen: command not found
.
FAILED

Test suite:     multi_arch (line 20)
Test case:      cache hit, direct mode
Failure reason: Expected "cache miss" to be 1, actual 0
```
