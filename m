From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: init at 0.12.0
Date: Sat, 04 Feb 2023 04:06:18 +0000
Message-ID: <214428.c1416654387@nixpkgs.nixlore.dev>
In-Reply-To: <214428@nixpkgs.nixlore.dev>
References: <214428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214428#issuecomment-1416654387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
openvino> /nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: /nix/store/2d2lhp3b4fwva16v4hnxswwc99z0k3ab-tbb-2020.3/lib/libtbb.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_release()@CXXABI_1.3.13'
openvino> /nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: /nix/store/2d2lhp3b4fwva16v4hnxswwc99z0k3ab-tbb-2020.3/lib/libtbb.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_addref()@CXXABI_1.3.13'
openvino> collect2: error: ld returned 1 exit status
openvino> make[2]: *** [docs/snippets/CMakeFiles/ov_integration_snippet.dir/build.make:98: bin/intel64/Release/ov_integration_snippet] Error 1
openvino> make[1]: *** [CMakeFiles/Makefile2:5351: docs/snippets/CMakeFiles/ov_integration_snippet.dir/all] Error 2
openvino> make[1]: *** Waiting for unfinished jobs....
````
