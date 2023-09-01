From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.94.5 -> 1.94.6
Date: Fri, 01 Sep 2023 17:19:06 +0000
Message-ID: <252804.c1703085433@nixpkgs.nixlore.dev>
In-Reply-To: <252804@nixpkgs.nixlore.dev>
References: <252804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252804#issuecomment-1703085433
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252804` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- fprintd
- fprintd.devdoc

  3 packages built:

- libfprint
- libfprint-2-tod1-vfs0090
- libfprint.devdoc

Error log:
<pre>Summary of Failures:

207/530 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_data_full                                                 >

Ok:                 529
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt
FAILED: meson-internal__test
/nix/store/z1rbrz2iki9n31li28mqw4bb6n2c2hg8-meson-1.2.0/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
