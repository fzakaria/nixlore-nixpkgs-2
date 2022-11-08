From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.scikit-learn` build failure on x86_64-linux as of `acf25773`
Date: Tue, 08 Nov 2022 20:01:41 +0000
Message-ID: <200115.c1307760659@nixpkgs.nixlore.dev>
In-Reply-To: <200115@nixpkgs.nixlore.dev>
References: <200115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200115#issuecomment-1307760659
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant log snippet appears to be:
```
stderr: =================================== FAILURES ===================================
stderr: _____________ test_check_n_features_in_after_fitting[KernelPCA()] ______________
stderr: [gw1] linux -- Python 3.10.8 /nix/store/xcaaly5shfy227ffs8nipxrd49b56iqq-python3-3.10.8/bin/python3.10
stderr: :-1: running the test CRASHED with signal 11
stderr: =============================== warnings summary ===============================
stderr: ../nix/store/yvh240a25qpddix0k4aczjnriaszxzn5-python3.10-setuptools-65.3.0/lib/python3.10/site-packages/_distutils_hack/__init__.py:18
...
```
