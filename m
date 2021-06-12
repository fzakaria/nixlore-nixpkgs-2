From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xknx: 0.18.5 -> 0.18.7
Date: Sat, 12 Jun 2021 18:05:14 +0000
Message-ID: <126666.c860088599@nixpkgs.nixlore.dev>
In-Reply-To: <126666@nixpkgs.nixlore.dev>
References: <126666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126666#issuecomment-860088599
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/269qfdl1bs0glqhkaz6miqzjvn39q3sb-python3.9-xknx-0.18.6.drv' failed with exit code 1; last 10 log lines:
          assert binaryinput.state
          await asyncio.sleep(reset_after_sec * 1.2)
  >       assert not binaryinput.state
  E       assert not True
  E        +  where True = <xknx.devices.binary_sensor.BinarySensor object at 0x10c6800a0>.state
  
  test/devices_tests/binary_sensor_test.py:95: AssertionError
  =========================== short test summary info ============================
  FAILED test/devices_tests/binary_sensor_test.py::TestBinarySensor::test_process_reset_after
  ======================= 1 failed, 1639 passed in 11.94s ========================
```
