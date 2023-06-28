From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.11.2 -> 3.12.0
Date: Wed, 28 Jun 2023 02:03:31 +0000
Message-ID: <240229.c1610515023@nixpkgs.nixlore.dev>
In-Reply-To: <240229@nixpkgs.nixlore.dev>
References: <240229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240229#issuecomment-1610515023
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shapely appears broken during nixpkgs-review -- not yet sure if this is due to GEOS or a preexisting failure.
```
error: builder for '/nix/store/zxkldmrggbhlz0iicgbwnfq528iawi8c-python3.10-pygeos-0.14.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_134-geom_234] - Failed: DID NOT RAISE <class 'pygeos.GEOSException'>
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_135-geom_235] - AssertionError: Regex pattern did not match.
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_136-geom_236] - AssertionError: Regex pattern did not match.
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_137-geom_237] - AssertionError: Regex pattern did not match.
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_138-geom_238] - AssertionError: Regex pattern did not match.
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_139-geom_239] - AssertionError: Regex pattern did not match.
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_140-geom_240] - AssertionError: Regex pattern did not match.
       > FAILED pygeos/tests/test_set_operations.py::test_coverage_union_non_polygon_inputs[geom_141-geom_241] - AssertionError: Regex pattern did not match.
       > = 48 failed, 2573 passed, 22 skipped, 1 xfailed, 22 xpassed, 18 warnings in 17.18s =
       > /nix/store/mas4ifv1v6llnqkyxq5w235x0hdq5yq3-stdenv-darwin/setup: line 1606: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/zxkldmrggbhlz0iicgbwnfq528iawi8c-python3.10-pygeos-0.14.drv'.
```
