From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-appbuilder: 2.3.0 -> 3.1.1
Date: Tue, 19 Jan 2021 18:27:18 +0000
Message-ID: <109986.c763034851@nixpkgs.nixlore.dev>
In-Reply-To: <109986@nixpkgs.nixlore.dev>
References: <109986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109986#issuecomment-763034851
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I can't get a clean build b/c of failures with ``python37Packages.virtualenv``

```
builder for '/nix/store/3han1yi5k9xlnpggxmikdfksn6bjncdw-python3.7-virtualenv-20.3.1.drv' failed with exit code 1; last 10 log lines:
  FAILED tests/unit/activation/test_xonsh.py::test_xonsh[with_prompt] - IndexEr...
  FAILED tests/unit/activation/test_xonsh.py::test_xonsh[no_prompt] - IndexErro...
  ===== 2 failed, 209 passed, 15 skipped, 2 deselected, 1 warning in 38.45s ======


Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/109986

2 packages failed to build:
apache-airflow python37Packages.flask-appbuilder

2 packages built:
python38Packages.flask-appbuilder python39Packages.flask-appbuilder
```
