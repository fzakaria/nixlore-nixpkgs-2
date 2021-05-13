From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Thu, 13 May 2021 08:08:29 +0000
Message-ID: <122687.c840396056@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-840396056
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still getting a segfault in the tests on macos 10.15 :(
> 
> ```
> tests/test_common.py::test_estimators[NuSVC()-check_classifiers_train(readonly_memmap=True)] Fatal Python error: Segmentation fault
> ```

@risicle Can you reproduce this locally? I am on macos 10.15 as well and the tests pass locally. I thought this fails on hydra only.
