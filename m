From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-rerunfailures:_10.3_?= =?utf-8?q?=E2=86=92_11.0?=
Date: Wed, 01 Feb 2023 02:15:23 +0000
Message-ID: <213866.c1411352286@nixpkgs.nixlore.dev>
In-Reply-To: <213866@nixpkgs.nixlore.dev>
References: <213866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213866#issuecomment-1411352286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We also require `pytestCheckHook` in case pytest is going to be used, which at the same time introduces it into the `checkPhase`.
> 
> Also in `propagatedBuildInputs` or only in `nativeCheckInputs`?

That was meant for packages consuming `pytest-rerunfailures`, not the package itself. Please see the review comments.
