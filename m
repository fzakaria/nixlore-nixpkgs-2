From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2021.10.2 -> 2021.10.4
Date: Tue, 12 Oct 2021 16:05:33 +0000
Message-ID: <141263.c941154010@nixpkgs.nixlore.dev>
In-Reply-To: <141263@nixpkgs.nixlore.dev>
References: <141263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141263#issuecomment-941154010
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are failing for me as well locally. Kind of interesting that they pass in the upstream CI.

```bash
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-docker-container-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-hassio-supervisor-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-container-container-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-haio-haio-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-pypi-pypi-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-supervisor-supervisor-latest_version]
= 6 failed, 14291 passed, 11 skipped, 2 xfailed, 541 warnings in 4286.48s (1:11:26) =
```
