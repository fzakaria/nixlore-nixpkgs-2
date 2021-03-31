From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.zeroconf: 0.28.8 -> 0.29.0
Date: Wed, 31 Mar 2021 22:20:40 +0000
Message-ID: <117733.c811503912@nixpkgs.nixlore.dev>
In-Reply-To: <117733@nixpkgs.nixlore.dev>
References: <117733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117733#issuecomment-811503912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/cig6988fdq59hfb6dn9qla9w0jzpqc9z-python3.8-pynetdicom-1.5.6.drv' failed with exit code 1; last 10 log lines:
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED pynetdicom/apps/tests/test_qrscp_find.py::TestFindSCP::test_sr_query
  FAILED pynetdicom/apps/tests/test_qrscp_find.py::TestFindSCPCLI::test_sr_query
  FAILED pynetdicom/apps/tests/test_qrscp_get.py::TestGetSCP::test_basic - asse...
  FAILED pynetdicom/apps/tests/test_qrscp_get.py::TestGetSCPCLI::test_basic - a...
  FAILED pynetdicom/apps/tests/test_qrscp_move.py::TestMoveSCP::test_basic - as...
  FAILED pynetdicom/apps/tests/test_qrscp_move.py::TestMoveSCPCLI::test_basic
  = 6 failed, 2617 passed, 45 skipped, 599 deselected, 293 warnings in 1225.26s (0:20:25) =
  builder for '/nix/store/cig6988fdq59hfb6dn9qla9w0jzpqc9z-python3.8-pynetdicom-1.5.6.drv' failed with exit code 1
```
