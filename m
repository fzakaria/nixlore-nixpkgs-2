From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip-audit: 2.4.12 -> 2.5.4
Date: Tue, 04 Apr 2023 06:18:59 +0000
Message-ID: <224590.r1370271377@nixpkgs.nixlore.dev>
In-Reply-To: <224590@nixpkgs.nixlore.dev>
References: <224590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224590#pullrequestreview-1370271377
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/xnnvv6i42kx2fwhw1rak0p3pv7sfq716-pip-audit-2.5.4.drv' failed with exit code 1;
       last 10 log lines:
       > E               AttributeError: 'Component' object has no attribute 'add_vulnerability'
       >
       > pip_audit/_format/cyclonedx.py:37: AttributeError
       > =========================== short test summary info ============================
       > FAILED test/format/test_cyclonedx.py::test_cyclonedx_inner_json - AttributeError: 'Component' object has no attribute 'add_vulnerability'
       > FAILED test/format/test_cyclonedx.py::test_cyclonedx_inner_xml - AttributeError: 'Component' object has no attribute 'add_vulnerability'
       > FAILED test/format/test_cyclonedx.py::test_cyclonedx_skipped_dep - AttributeError: 'Component' object has no attribute 'add_vulnerability'
       > FAILED test/format/test_cyclonedx.py::test_cyclonedx_fix - AttributeError: 'Component' object has no attribute 'add_vulnerability'
       > ================= 4 failed, 91 passed, 13 deselected in 0.64s ==================
```
