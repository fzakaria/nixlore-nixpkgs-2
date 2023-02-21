From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlxtend: fix tests
Date: Tue, 21 Feb 2023 08:45:36 +0000
Message-ID: <217278.c1438066037@nixpkgs.nixlore.dev>
In-Reply-To: <217278@nixpkgs.nixlore.dev>
References: <217278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217278#issuecomment-1438066037
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217278` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python310Packages.mlxtend

`nix-review` fails for me with:
```bash
       >     np.array(data_sorted), np.array(oht.inverse_transform(expect))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED mlxtend/evaluate/tests/test_feature_importance.py::test_feature_groups - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name ...
       > ==== 1 failed, 583 passed, 7 deselected, 925 warnings in 233.20s (0:03:53) =====
```
