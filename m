From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.9.4 -> 0.9.5
Date: Fri, 19 Mar 2021 21:27:48 +0000
Message-ID: <116939.c803143598@nixpkgs.nixlore.dev>
In-Reply-To: <116939@nixpkgs.nixlore.dev>
References: <116939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116939#issuecomment-803143598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libkml

  3 packages built:

- boca
- freac
- uriparser
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/zy7s7qdk8zdbc2wlknhshhhqyf1bbdsw-libkml-1.3.0.drv' failed with exit code 2; last 10 log lines:
  130/130 Test  #21: base_zip_file ............................   Passed    0.86 sec
  
  99% tests passed, 1 tests failed out of 130
  
  Total Test time (real) =   0.88 sec
  
  The following tests FAILED:
           9 - base_string_util (Failed)
  Errors while running CTest
  make: *** [Makefile:149: test] Error 8
```
