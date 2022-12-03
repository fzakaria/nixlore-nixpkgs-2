From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pynitrokey fails to build
Date: Sat, 03 Dec 2022 18:54:23 +0000
Message-ID: <204333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204333
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pynitrokey`

### Build log
```
[ 47%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gattc_primary_services_discover.c.o
[ 47%] Building CXX object CMakeFiles/nrf_ble_driver_obj_sd_api_v6.dir/src/common/transport/uart_transport.cpp.o
[ 48%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gattc_read.c.o
Processing ./spsdk-1.6.3-py3-none-any.whl
Requirement already satisfied: commentjson<1,>=0.9 in /nix/store/w9ga8a83hy4c3m9y0qplfy150g2hc7nf-python3.10-commentjson-0.9.0/lib/python3.10/site-packages (from spsdk==1.6.3) (0.9.0)
Requirement already satisfied: pypemicro<0.2.0,>=0.1.9 in /nix/store/8i7whx2xbd6cgcmd1f0rpkrh5mbgzn21-python3.10-pypemicro-0.1.9/lib/python3.10/site-packages (from spsdk==1.6.3) (0.1.9)
Requirement already satisfied: libusbsio>=2.1.11 in /nix/store/903jky94asmbdnfz0arxi6yy8ydsk3pg-python3.10-libusbsio-2.1.11/lib/python3.10/site-packages (from spsdk==1.6.3) (2.1.11)
Requirement already satisfied: fastjsonschema>=2.15.1 in /nix/store/igan2imwkz1xjjm2p4rvrs8g0hrq0baf-python3.10-fastjsonschema-2.16.2/lib/python3.10/site-packages (from spsdk==1.6.3) (2.16.2)
Requirement already satisfied: click<8.2,>=7.1 in /nix/store/acc0azvasyw0gg1b25bpnhb94c6c0z33-python3.10-click-8.1.3/lib/python3.10/site-packages (from spsdk==1.6.3) (8.1.3)
Requirement already satisfied: crcmod==1.7 in /nix/store/pjichbcnbcsn2y1alkjgp811p076yjy2-python3.10-crcmod-1.7/lib/python3.10/site-packages (from spsdk==1.6.3) (1.7)
Requirement already satisfied: cmsis-pack-manager in /nix/store/274i5jd3aa16cmpkpn6xfhds2vfhjqr3-python3.10-cmsis-pack-manager-0.4.0/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4.0)
Requirement already satisfied: pyocd in /nix/store/qw469nx76yx1a49b5a486kikd5af2rja-python3.10-pyocd-0.34.1/lib/python3.10/site-packages (from spsdk==1.6.3) (0.0.0)
Requirement already satisfied: asn1crypto<2,>=1.2 in /nix/store/kxq55c067dyb2yc0r784vnnz85nzds1b-python3.10-asn1crypto-1.5.1/lib/python3.10/site-packages (from spsdk==1.6.3) (1.5.1)
Requirement already satisfied: click-option-group<0.6,>=0.3.0 in /nix/store/ih8b10r6krrahmmlycpwz3vh2fh8d6cd-python3.10-click-option-group-0.5.5/lib/python3.10/site-packages (from spsdk==1.6.3) (0.5.5)
Requirement already satisfied: deepmerge in /nix/store/hvl065srk564bw5wdvik6i9icz6j2mr2-python3.10-deepmerge-1.0.1/lib/python3.10/site-packages (from spsdk==1.6.3) (1.0.1)
Requirement already satisfied: jinja2 in /nix/store/c3p6yihd35mpgqgxx5jmdvsz59bf9h4g-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from spsdk==1.6.3) (3.1.2)
Requirement already satisfied: pylink-square in /nix/store/j43a8iz48s0badbc08pcxqbxplh5w6pc-python3.10-pylink-square-0.14.2/lib/python3.10/site-packages (from spsdk==1.6.3) (0.14.2)
Requirement already satisfied: pycryptodome<4,>=3.9.3 in /nix/store/m4h033jjb4r3b8daywbi49f8gr2qwnjj-python3.10-pycryptodome-3.15.0/lib/python3.10/site-packages (from spsdk==1.6.3) (3.15.0)
Requirement already satisfied: sly==0.4 in /nix/store/ndbafpnf70zsh617d9cy8gar1wb6a1yl-python3.10-sly-0.4/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4)
Requirement already satisfied: bitstring<3.2,>=3.1 in /nix/store/ha1aidz9730488ry0y766xrwcbyrk5vj-python3.10-bitstring-3.1.9/lib/python3.10/site-packages (from spsdk==1.6.3) (3.1.9)
Requirement already satisfied: hexdump~=3.3 in /nix/store/0kqhggg60v5z3qniwnd3xbjbl37q5ssh-python3.10-hexdump-3.3/lib/python3.10/site-packages (from spsdk==1.6.3) (3.3)
Requirement already satisfied: colorama<1,>=0.4.4 in /nix/store/lqcrqp828a76av6qpb2a3h722lli0dl5-python3.10-colorama-0.4.6/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4.6)
ERROR: Could not find a version that satisfies the requirement bincopy<17.11 (from spsdk) (from versions: none)
ERROR: No matching distribution found for bincopy<17.11
[ 48%] Building CXX object CMakeFiles/nrf_ble_driver_obj_sd_api_v6.dir/src/common/platform/linux/serial_port_enum.cpp.o
[ 48%] Building C object CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/sd_api_v2/sdk/components/serialization/application/codecs/s130/serializers/ble_gattc_relationships_discover.c.o

error: builder for '/nix/store/wqb6yk9vl9yvws8yvblz1gz9mbcvk9zl-python3.10-spsdk-1.6.3.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: jinja2 in /nix/store/c3p6yihd35mpgqgxx5jmdvsz59bf9h4g-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from spsdk==1.6.3) (3.1.2)
       > Requirement already satisfied: pylink-square in /nix/store/j43a8iz48s0badbc08pcxqbxplh5w6pc-python3.10-pylink-square-0.14.2/lib/python3.10/site-packages (from spsdk==1.6.3) (0.14.2)
       > Requirement already satisfied: pycryptodome<4,>=3.9.3 in /nix/store/m4h033jjb4r3b8daywbi49f8gr2qwnjj-python3.10-pycryptodome-3.15.0/lib/python3.10/site-packages (from spsdk==1.6.3) (3.15.0)
       > Requirement already satisfied: sly==0.4 in /nix/store/ndbafpnf70zsh617d9cy8gar1wb6a1yl-python3.10-sly-0.4/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4)
       > Requirement already satisfied: bitstring<3.2,>=3.1 in /nix/store/ha1aidz9730488ry0y766xrwcbyrk5vj-python3.10-bitstring-3.1.9/lib/python3.10/site-packages (from spsdk==1.6.3) (3.1.9)
       > Requirement already satisfied: hexdump~=3.3 in /nix/store/0kqhggg60v5z3qniwnd3xbjbl37q5ssh-python3.10-hexdump-3.3/lib/python3.10/site-packages (from spsdk==1.6.3) (3.3)
       > Requirement already satisfied: colorama<1,>=0.4.4 in /nix/store/lqcrqp828a76av6qpb2a3h722lli0dl5-python3.10-colorama-0.4.6/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4.6)
       > ERROR: Could not find a version that satisfies the requirement bincopy<17.11 (from spsdk) (from versions: none)
       > ERROR: No matching distribution found for bincopy<17.11
       > 
       For full logs, run 'nix log /nix/store/wqb6yk9vl9yvws8yvblz1gz9mbcvk9zl-python3.10-spsdk-1.6.3.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-pc-ble-driver-4.1.4.drv-0/source/build/CMakeFiles/nrf_ble_driver_obj_sd_api_v6.dir/src/sd_api_v6': Directory not empty
error: 1 dependencies of derivation '/nix/store/c9d4wm5yblbg69rfpr8yzazbbv8zxb4m-pynitrokey-0.4.27.drv' failed to build
```
### Additional context

### Notify maintainers

@frogamic

### Metadata
```console
- host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.git.8bbe1bb1f73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/home/raito/dev/github.com/NixOS/nixpkgs`
```
I will submit a PR shortly once I am back on my laptop.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204333
