From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.6 -> 2.6.7
Date: Sun, 02 May 2021 11:36:22 +0000
Message-ID: <121491.c830795423@nixpkgs.nixlore.dev>
In-Reply-To: <121491@nixpkgs.nixlore.dev>
References: <121491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121491#issuecomment-830795423
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121491` at 0dc3d793 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- bareos

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  6 packages built successfully:

- keysmith
- krunner-pass
- oathToolkit
- passExtensions.pass-otp
- plasma-pass
- rofi-pass

--------

Result of `nixpkgs-review pr 121491` at 0dc3d793 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- bareos
- samba4Full
- sambaFull

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  6 packages built successfully:

- keysmith
- krunner-pass
- oathToolkit
- passExtensions.pass-otp
- plasma-pass
- rofi-pass

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/security/oath-toolkit/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
