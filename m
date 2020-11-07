From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-15_x: 15.0.1 -> 15.1.0
Date: Sat, 07 Nov 2020 19:47:51 +0000
Message-ID: <102852.c723486717@nixpkgs.nixlore.dev>
In-Reply-To: <102852@nixpkgs.nixlore.dev>
References: <102852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102852#issuecomment-723486717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102852` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lumo

  2 packages built:

- nodejs-15_x (nodejs_latest)
- nodejs-slim-15_x (nodejs-slim_latest)
```
out/Release/obj.target/gtest/deps/gtest/src/gtest_main.o.d.raw   -c
  touch /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.target/node_dtrace_header.stamp
  touch /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.target/node_dtrace_ustack.stamp
  touch /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.target/node_dtrace_provider.stamp
  touch /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.target/node_etw.stamp
  touch /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.target/specialize_node_d.stamp
  rm -f /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/deps/v8/gypfiles/libv8_libbase.a && ./gyp-mac-tool filter-libtool libtool  -static -o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/deps/v8/gypfiles/libv8_libbase.a /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/bits.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/cpu.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/debug/stack_trace.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/division-by-constant.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/file-utils.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/functional.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/ieee754.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/logging.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/once.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/page-allocator.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/condition-variable.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/mutex.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/semaphore.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/time.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/sys-info.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/utils/random-number-generator.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/debug/stack_trace_posix.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/platform-macos.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/platform-posix.o /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/v8_libbase/deps/v8/src/base/platform/platform-posix-time.o
  touch /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.target/deps/v8/gypfiles/postmortem-metadata.stamp
/bin/sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
make[1]: *** [deps/v8/gypfiles/v8_libbase.host.mk:177: /private/tmp/nix-build-lumo-1.10.1.drv-0/lumo/tmp/node/11.13.0/out/Release/obj.host/deps/v8/gypfiles/libv8_libbase.a] Error 126
make[1]: *** Waiting for unfinished jobs....
../deps/gtest/src/gtest.cc:376:12: warning: missing field 'owner_' initializer [-Wmissing-field-initializers]
GTEST_API_ GTEST_DEFINE_STATIC_MUTEX_(g_linked_ptr_mutex);
           ^
../deps/gtest/include/gtest/internal/gtest-port.h:1949:80: note: expanded from macro 'GTEST_DEFINE_STATIC_MUTEX_'
     ::testing::internal::MutexBase mutex = { PTHREAD_MUTEX_INITIALIZER, false }
                                                                               ^
1 warning generated.
rm 07fb4597d0c54d7b34e15c094b2443958eca7905.intermediate
make: *** [Makefile:100: node] Error 2
....> ERROR: The release executable has not been generated. This indicates a failure in the build process. There is likely additional information above.
```
