From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.simpy: 4.0.1 -> 4.0.2
Date: Mon, 14 Aug 2023 01:21:40 +0000
Message-ID: <248962.c1676538785@nixpkgs.nixlore.dev>
In-Reply-To: <248962@nixpkgs.nixlore.dev>
References: <248962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248962#issuecomment-1676538785
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED docs/topical_guides/real-time-simulations.rst::real-time-simulations.rst
       > FAILED tests/test_rt.py::test_rt[0.1] - RuntimeError: Simulation too slow for real time (0.160s).
       > FAILED tests/test_rt.py::test_rt[0.05] - RuntimeError: Simulation too slow for real time (0.069s).
       > FAILED tests/test_rt.py::test_rt[0.15] - assert False
       > FAILED tests/test_rt.py::test_rt_multiple_call - RuntimeError: Simulation too slow for real time (0.083s).
       > FAILED tests/test_rt.py::test_rt_slow_sim_no_error - assert False
       > FAILED tests/test_rt.py::test_rt_sync - RuntimeError: Simulation too slow for real time (0.060s).
       > ========== 7 failed, 151 passed, 10 deselected, 11 warnings in 3.57s ===========
       > /nix/store/wc1y9miss7q2yk46rgjrfikx8r4r3fjz-stdenv-darwin/setup: line 1607: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/scdwsb3g1lnj4dd4989kf3ywsg27xn7g-python3.11-simpy-4.0.2.drv'.
```
on darwin
