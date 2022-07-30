From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trectools: init at 0.0.49
Date: Sat, 30 Jul 2022 13:41:29 +0000
Message-ID: <180500.c1200159984@nixpkgs.nixlore.dev>
In-Reply-To: <180500@nixpkgs.nixlore.dev>
References: <180500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180500#issuecomment-1200159984
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the log of ofborg still shows the same message, but it seems the tests are still being run.
```
running install tests
test_check_qrel_coverage (testtrecrun.TestTrecRun) ... ok
test_get_filename (testtrecrun.TestTrecRun) ... ok
test_get_full_filename_path (testtrecrun.TestTrecRun) ... ok
test_get_mean_coverage (testtrecrun.TestTrecRun) ... ok
test_get_top_documents (testtrecrun.TestTrecRun) ... ok
test_topics (testtrecrun.TestTrecRun) ... ok
test_topics_intersection_with (testtrecrun.TestTrecRun) ... ok
test_get_map (testtreceval.TestTrecEval) ... ok
test_get_precision (testtreceval.TestTrecEval) ... [0.028] [0.004]
[0.294] [0.04]
[0.016] [0.008]
[0.022] [0.004]
[0.01] [0.006]
[0.044] [0.018]
[0.042] [0.026]
[0.064] [0.014]
[0.012] [0.002]
[0.122] [0.04]
ok
test_get_reciprocal_rank (testtreceval.TestTrecEval) ... ok

----------------------------------------------------------------------
Ran 10 tests in 1.903s

OK

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: trectools
```
If anyone knows why another test is run, please let me know what I'm doing wrong.
