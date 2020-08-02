From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honggfuzz: 2.2 -> 2.3.1
Date: Sun, 02 Aug 2020 06:10:55 +0000
Message-ID: <94506.c667633913@nixpkgs.nixlore.dev>
In-Reply-To: <94506@nixpkgs.nixlore.dev>
References: <94506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94506#issuecomment-667633913
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this need to be wrapped?

```
[nix-shell:~/.cache/nixpkgs-review/pr-94506]$ find $buildInputs
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin/hfuzz-clang
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin/honggfuzz
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin/hfuzz-cc
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin/hfuzz-gcc
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin/hfuzz-g++
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/bin/hfuzz-clang++
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/nix-support
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/nix-support/propagated-build-inputs
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfcommon
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfcommon/util.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfcommon/common.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfcommon/ns.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfcommon/files.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfcommon/log.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhnetdriver
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhnetdriver/netdriver.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfuzz
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfuzz/fetch.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfuzz/performance.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfuzz/persistent.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfuzz/instrument.h
/nix/store/ffaxd2ybr3gy9ykwhbmsm4x61r7vl5am-honggfuzz-2.3.1/include/libhfuzz/libhfuzz.h

[nix-shell:~/.cache/nixpkgs-review/pr-94506]$ hfuzz-cc
[2020-08-02T07:09:49+0100][F][17230] execCC():202 execvp('clang7'): No such file or directory

[nix-shell:~/.cache/nixpkgs-review/pr-94506]$ hfuzz-clang
[2020-08-02T07:09:58+0100][F][17331] execCC():202 execvp('clang7'): No such file or directory
```
