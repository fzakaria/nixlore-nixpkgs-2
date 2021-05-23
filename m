From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Sun, 23 May 2021 17:24:10 +0000
Message-ID: <122687.c846596821@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-846596821
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the darwin build still fails on these tests. 
```
> FAILED tests/test_common.py::test_estimators[NuSVR()-check_regressors_train(readonly_memmap=True)]
> FAILED tests/test_common.py::test_estimators[SVC()-check_classifiers_train(readonly_memmap=True)]
> FAILED utils/tests/test_estimator_checks.py::test_xfail_ignored_in_check_estimator
> FAILED tests/test_common.py::test_estimators[SVR()-check_regressors_train(readonly_memmap=True)]
```
