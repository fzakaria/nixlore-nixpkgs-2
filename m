From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-compute-engine: fix incorrect usage of buildPythonApplication
Date: Mon, 05 Apr 2021 11:46:17 +0000
Message-ID: <118585.c813354579@nixpkgs.nixlore.dev>
In-Reply-To: <118585@nixpkgs.nixlore.dev>
References: <118585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585#issuecomment-813354579
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118585` at a9d8afeb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- google-compute-engine (python38Packages.google-compute-engine)

  259 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/boto_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/compat_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/test_compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/oslogin_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/clock_skew/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/instance_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/tests/helpers_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_watcher.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/tests/ip_forwarding_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/tests/helpers_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_watcher.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/instance_setup/instance_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/tests/compute_auth_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/tests/compute_auth_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/helpers.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/file_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/network_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/network_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/config_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/config_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/accounts_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/metadata_watcher_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/accounts_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/network_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: unused-argument

Unused argument: `systemd`.
Near pkgs/tools/virtualization/google-compute-engine/default.nix:6:3:
```
  |
6 | , systemd
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/accounts_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/tests/network_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_retriever_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/accounts_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/config_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/boto_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_executor.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/ip_forwarding_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/file_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/network_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/constants.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_watcher.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/tests/compute_auth_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_executor.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_retriever_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/network_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/compat_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/logger_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/tests/boto_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/helpers.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_executor_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/tests/boto_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/tests/network_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/metadata_watcher_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_executor_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/logger.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/network_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/compute_auth.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/file_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/constants.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/network_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_retriever.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/logger_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/compute_auth.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/network_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/instance_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/config_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/clock_skew/tests/clock_skew_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/tests/oslogin_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/ip_forwarding_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/file_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/network_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/instance_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/clock_skew/tests/clock_skew_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/network_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/tests/oslogin_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/test_compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/instance_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/test_compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/clock_skew/clock_skew_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/logger.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/tests/network_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/accounts_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/tests/ip_forwarding_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/clock_skew/tests/clock_skew_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/boto_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/network_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/ip_forwarding_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/clock_skew/clock_skew_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/clock_skew/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/config_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/oslogin_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/logger.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_retriever.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/network_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_retriever_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/tests/oslogin_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/file_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/config_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/clock_skew/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/metadata_watcher_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/logger_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/clock_skew/clock_skew_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_retriever.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/constants.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/file_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/compute_auth.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/tests/boto_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/oslogin_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/tests/ip_forwarding_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/compat_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
--------

Result of `nixpkgs-review pr 118585` at a9d8afeb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- google-cloud-sdk-gce
- google-compute-engine (python38Packages.google-compute-engine)

  259 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/config_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/metadata_watcher_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/constants.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/ip_forwarding_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/clock_skew/clock_skew_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/logger.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/logger_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/network_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_watcher.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/accounts_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/logger_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/ip_forwarding_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/metadata_watcher_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: unused-argument

Unused argument: `systemd`.
Near pkgs/tools/virtualization/google-compute-engine/default.nix:6:3:
```
  |
6 | , systemd
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/tests/compute_auth_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/tests/boto_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/compute_auth.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/accounts_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_executor_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/network_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/instance_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/tests/network_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/network_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/boto_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_watcher.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/tests/network_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_retriever_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/tests/compute_auth_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/constants.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/config_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/network_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/clock_skew/tests/clock_skew_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_executor.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/tests/ip_forwarding_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/tests/compute_auth_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_executor.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/logger.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/tests/helpers_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_retriever.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/config_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/config_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/file_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_executor_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/boto_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/file_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/accounts_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/helpers.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/file_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/file_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/network_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_retriever_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/tests/oslogin_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/tests/boto_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/file_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/clock_skew/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_retriever_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/config_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/clock_skew/tests/clock_skew_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/network_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/test_compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/tests/oslogin_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_retriever.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/config_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_manager.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/accounts_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/compat_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/test_compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/test_compat.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_9/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/clock_skew/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/compute_auth.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/boto/tests/boto_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/tests/logger_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/compat_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/compat_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/tests/ip_forwarding_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/instance_setup/instance_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/script_retriever.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/clock_skew/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/tests/ip_forwarding_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/logger.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/tests/metadata_watcher_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/tests/network_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/clock_skew/clock_skew_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/clock_skew/tests/clock_skew_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_watcher.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/network_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/instance_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/tests/accounts_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/constants.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/tests/network_daemon_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_7/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/tests/helpers_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/clock_skew/clock_skew_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/ip_forwarding.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/boto/boto_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/network_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/compute_auth.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/helpers.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/el_6/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_12/tests/utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/distro_lib/freebsd_11/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/sles_11/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/instance_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/network_setup/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/networking/ip_forwarding/tests/ip_forwarding_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/network_setup/network_setup.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/accounts/oslogin_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/oslogin_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/accounts/oslogin_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/file_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/boto/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/instance_setup/tests/instance_config_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/accounts_daemon.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/networking/tests/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/networking/network_setup/tests/network_setup_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/network_utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'google_compute_engine/accounts/tests/oslogin_utils_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/__init__.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/distro_lib/debian_8/utils.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/systemctl' doesn't match anything in file 'google_compute_engine/metadata_scripts/tests/script_manager_test.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/hwclock' doesn't match anything in file 'google_compute_engine/instance_setup/instance_config.py'
Near pkgs/tools/virtualization/google-compute-engine/default.nix:61:0:
```
   |
61 |     description = "Google Compute Engine tools and services";
   | ^
```
