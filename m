From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdx-license-list-data: make all formats available
Date: Sat, 26 Feb 2022 12:34:08 +0000
Message-ID: <161958.c1052113275@nixpkgs.nixlore.dev>
In-Reply-To: <161958@nixpkgs.nixlore.dev>
References: <161958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161958#issuecomment-1052113275
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161958` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- esphome
- platformio
- spdx-license-list-data

---

And in `schema.py` of the new `platformio` derivation:
```session
$ grep "spdx-license" /nix/store/sf4v87wkfzq8m1bdmcfg7pva5c6vvywp-platformio-5.2.4/lib/python3.9/site-packages/platformio/package/manifest/schema.py
        with open("/nix/store/cj3f76bg0q0x5qjiq40zrhvja83271d5-spdx-license-list-data-3.16-json/json/licenses.json") as f:

$ ls -lh /nix/store/cj3f76bg0q0x5qjiq40zrhvja83271d5-spdx-license-list-data-3.16-json/json/
total 252K
dr-xr-xr-x 2 root root  20K  1 janv.  1970 details
dr-xr-xr-x 2 root root 4,0K  1 janv.  1970 exceptions
-r--r--r-- 1 root root  16K  1 janv.  1970 exceptions.json
-r--r--r-- 1 root root 212K  1 janv.  1970 licenses.json
```
