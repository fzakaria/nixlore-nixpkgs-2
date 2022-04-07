From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cassowary: enable tests
Date: Thu, 07 Apr 2022 19:22:00 +0000
Message-ID: <167763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167763
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cassowary: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestBoxPlot
--- PASS: TestBoxPlot (0.03s)
=== RUN   TestPutCloudwatchMetrics
--- PASS: TestPutCloudwatchMetrics (0.00s)
=== RUN   TestValidURL
--- PASS: TestValidURL (0.00s)
=== RUN   TestSplitHeaders
--- PASS: TestSplitHeaders (0.00s)
=== RUN   TestTLSScheme
--- PASS: TestTLSScheme (0.00s)
=== RUN   TestSuffixes
--- PASS: TestSuffixes (0.00s)
=== RUN   TestBins
--- PASS: TestBins (0.00s)
=== RUN   TestHistOutput
--- PASS: TestHistOutput (0.03s)
=== RUN   TestLoadCoordinate
--- PASS: TestLoadCoordinate (0.00s)
=== RUN   TestLoadCoordinateURLPaths
--- PASS: TestLoadCoordinateURLPaths (0.00s)
=== RUN   TestCoordinateTLSConfig
--- PASS: TestCoordinateTLSConfig (0.04s)
=== RUN   TestPromGwPush
--- PASS: TestPromGwPush (0.00s)
=== RUN   TestCalcMean
--- PASS: TestCalcMean (0.00s)
=== RUN   TestCalcMedian
--- PASS: TestCalcMedian (0.00s)
=== RUN   TestCalcVariance
--- PASS: TestCalcVariance (0.00s)
=== RUN   TestCalcStdDev
--- PASS: TestCalcStdDev (0.00s)
=== RUN   Test95Percentile
--- PASS: Test95Percentile (0.00s)
=== RUN   TestFailedRequests
--- PASS: TestFailedRequests (0.00s)
PASS
ok  	github.com/rogerwelin/cassowary/pkg/client	0.100s
```

Runned on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167763
base-commit: 216c78db4d10e85b324acca9ac0d1af7f2df2031
