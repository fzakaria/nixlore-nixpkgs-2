From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.greeclimate: 0.12.5 -> 1.0.0
Date: Sun, 21 Nov 2021 03:35:19 +0000
Message-ID: <146833.c974749682@nixpkgs.nixlore.dev>
In-Reply-To: <146833@nixpkgs.nixlore.dev>
References: <146833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146833#issuecomment-974749682
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146833` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

 2 packages failed to build:

- python38Packages.greeclimate
- python39Packages.greeclimate
```
error: builder for '/nix/store/jk7asv132l922sx5a2qghgsh22wicdlm-python3.8-greeclimate-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/test_network.py::test_broadcast_timeout[addr0-127.255.255.255-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_broadcast_timeout[addr1-255.255.255.255-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_datagram_connect[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_create_stream[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_send_receive_device_data[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_bind_device[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_send_and_update_device_status_using_val[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_send_and_update_device_status_using_p[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_request_device_status[addr0-AddressFamily.AF_INET]
       > ======================== 18 failed, 59 passed in 1.06s =========================
       For full logs, run 'nix log /nix/store/jk7asv132l922sx5a2qghgsh22wicdlm-python3.8-greeclimate-1.0.0.drv'.
error: builder for '/nix/store/fr67irfqw4wiw4lsxdb0l5zypxdm01wg-python3.9-greeclimate-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/test_network.py::test_broadcast_timeout[addr0-127.255.255.255-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_broadcast_timeout[addr1-255.255.255.255-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_datagram_connect[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_create_stream[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_send_receive_device_data[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_bind_device[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_send_and_update_device_status_using_val[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_send_and_update_device_status_using_p[addr0-AddressFamily.AF_INET]
       > FAILED tests/test_network.py::test_request_device_status[addr0-AddressFamily.AF_INET]
       > ======================== 18 failed, 59 passed in 1.07s =========================
       For full logs, run 'nix log /nix/store/fr67irfqw4wiw4lsxdb0l5zypxdm01wg-python3.9-greeclimate-1.0.0.drv'.
error: 2 dependencies of derivation '/nix/store/1q881728z50hr02bdz3ssvhicik5sgvv-review-shell.drv' failed to build
```
