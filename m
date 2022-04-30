From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pynws: 1.3.2 -> 1.4.1
Date: Sat, 30 Apr 2022 17:32:36 +0000
Message-ID: <166779.c1114024849@nixpkgs.nixlore.dev>
In-Reply-To: <166779@nixpkgs.nixlore.dev>
References: <166779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166779#issuecomment-1114024849
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166779` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant-component-tests.nws

  2 packages built:

- python310Packages.pynws
- python39Packages.pynws

Error:
```console
error: builder for '/nix/store/6yymjllsb44410l2flhzkvv9wd54n4p9-python3.9-pynws-1.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/test_simple_nws.py::test_nws_forecast_hourly[pyloop] - RuntimeEr...
       > FAILED tests/test_simple_nws.py::test_nws_forecast_strings[pyloop] - RuntimeE...
       > FAILED tests/test_simple_nws.py::test_nws_forecast_empty[pyloop] - RuntimeErr...
       > FAILED tests/test_simple_nws.py::test_nws_alerts_forecast_zone[pyloop] - Runt...
       > FAILED tests/test_simple_nws.py::test_nws_alerts_county_zone[pyloop] - Runtim...
       > FAILED tests/test_simple_nws.py::test_nws_alerts_fire_weather_zone[pyloop] - ...
       > FAILED tests/test_simple_nws.py::test_nws_alerts_all_zones[pyloop] - RuntimeE...
       > FAILED tests/test_simple_nws.py::test_nws_alerts_all_zones_after_forecast[pyloop]
       > FAILED tests/test_simple_nws.py::test_nws_alerts_all_zones_second_alert[pyloop]
       > ================== 41 failed, 2 passed, 172 warnings in 3.19s ==================
       For full logs, run 'nix log /nix/store/6yymjllsb44410l2flhzkvv9wd54n4p9-python3.9-pynws-1.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/3l61axr9m29q6dncdn6cx0afmiijpv89-homeassistant-test-nws-2022.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wz0bjxpdmf7frxv4xc1a7lzfp87c0ajd-review-shell.drv' failed to build
```
