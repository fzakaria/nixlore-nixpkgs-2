From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.12.4 -> 2021.12.5
Date: Fri, 24 Dec 2021 09:50:38 +0000
Message-ID: <151936.c1000759248@nixpkgs.nixlore.dev>
In-Reply-To: <151936@nixpkgs.nixlore.dev>
References: <151936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151936#issuecomment-1000759248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 151936` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  8 packages built:

- python38Packages.aiohue
- python38Packages.aiopvpc
- python38Packages.pytile
- python38Packages.xknx
- python39Packages.aiohue
- python39Packages.aiopvpc
- python39Packages.pytile
- python39Packages.xknx
```bash
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/components/august/test_binary_sensor.py::test_doorbell_update_via_pubnub[pyloop]
       > FAILED tests/components/stream/test_hls.py::test_hls_stream[pyloop] - assert ...
       > = 2 failed, 14982 passed, 11 skipped, 3 xfailed, 652 warnings in 2520.33s (0:42:00) =
```
