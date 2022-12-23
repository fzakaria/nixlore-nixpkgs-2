From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libusb1 - enable build with examples
Date: Fri, 23 Dec 2022 06:01:50 +0000
Message-ID: <207381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207381
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
require to build `libusb1` with the examples `(BUILD_EXAMPLES)` - specificaly `fxload` binary as it supports usb3 firmwares

### Expected behavior
Have `fxload` binary available for use

### Additional context
there is already a package for `fxload` though not supporting usb3, in addition this binary source code already exists ,actual source code  of `fxload` moved to `libusb` under `examples/fxload.c`.
https://github.com/libusb/libusb/blob/master/examples/fxload.c

https://github.com/NixOS/nixpkgs/issues/200152

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207381
