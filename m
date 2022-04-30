From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydeconz: 87 -> 88
Date: Sat, 30 Apr 2022 18:30:57 +0000
Message-ID: <167479.c1114033384@nixpkgs.nixlore.dev>
In-Reply-To: <167479@nixpkgs.nixlore.dev>
References: <167479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167479#issuecomment-1114033384
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 167479` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant-component-tests.deconz
- home-assistant-component-tests.zha

  2 packages built:

- python310Packages.pydeconz
- python39Packages.pydeconz
```console
error: builder for '/nix/store/4533kr4hb2dz9wii40s68g0ig79zh0is-python3.9-pydeconz-88.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR tests/test_sensors.py::test_temperature_sensor - Exception: Asynchronou...
       > ERROR tests/test_sensors.py::test_configure_thermostat - Exception: Asynchron...
       > ERROR tests/test_sensors.py::test_danfoss_thermostat - Exception: Asynchronou...
       > ERROR tests/test_sensors.py::test_eurotronic_thermostat - Exception: Asynchro...
       > ERROR tests/test_sensors.py::test_tuya_thermostat - Exception: Asynchronous f...
       > ERROR tests/test_sensors.py::test_time_sensor - Exception: Asynchronous fixtu...
       > ERROR tests/test_sensors.py::test_vibration_sensor - Exception: Asynchronous ...
       > ERROR tests/test_sensors.py::test_water_sensor - Exception: Asynchronous fixt...
       > ERROR tests/test_sensors.py::test_create_all_sensor_types - Exception: Asynch...
       > =================== 29 passed, 1 warning, 84 errors in 3.59s ===================
       For full logs, run 'nix log /nix/store/4533kr4hb2dz9wii40s68g0ig79zh0is-python3.9-pydeconz-88.drv'.
error: 1 dependencies of derivation '/nix/store/qra3fs3i5aj3w3jncqldvk6wzvrflgzh-homeassistant-test-deconz-2022.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gcbhyz3c32il9spgvqwjm3lymvjf7dli-homeassistant-test-zha-2022.4.7.drv' failed to build
error: 2 dependencies of derivation '/nix/store/hf7c8iv798w2f4mbzbwpxwa4ci36d8a7-review-shell.drv' failed to build
```
