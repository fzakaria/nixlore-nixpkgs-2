From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: 1.38.0 -> 2.4.0
Date: Wed, 09 Nov 2022 01:25:01 +0000
Message-ID: <198469.c1308067287@nixpkgs.nixlore.dev>
In-Reply-To: <198469@nixpkgs.nixlore.dev>
References: <198469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198469#issuecomment-1308067287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED: google/cloud/options_benchmark 
: && /nix/store/2bg235ac1s6cpxwr1pjagn6bj8q2425l-gcc-wrapper-11.3.0/bin/g++ -O3 -DNDEBUG  google/cloud/CMakeFiles/common_options_benchmark.dir/options_benchmark.cc.o -o google/cloud/options_benchmark  -Wl,-rpath,/build/source/build/google/cloud  google/cloud/libgoogle_cloud_cpp_common.so.2.4.0  /nix/store/hrfx6c2i5nr6nybrzp1bkw9nz31064ry-gbenchmark-1.6.1/lib/libbenchmark_main.a  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_bad_optional_access.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_time.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_civil_time.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_strings.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_throw_delegate.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_int128.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_strings_internal.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_base.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_spinlock_wait.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_time_zone.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_bad_variant_access.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_raw_logging_internal.so.2206.0.0  /nix/store/4882w766k6jk5xv6x6lrdny3arnfg2nf-abseil-cpp-20220623.1/lib/libabsl_log_severity.so.2206.0.0  /nix/store/sypwm392x9d506mk56vv4g4xm7ln2ygp-openssl-3.0.7/lib/libcrypto.so  /nix/store/hrfx6c2i5nr6nybrzp1bkw9nz31064ry-gbenchmark-1.6.1/lib/libbenchmark.a  -lrt && :
/nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39/bin/ld: google/cloud/libgoogle_cloud_cpp_common.so.2.4.0: undefined reference to `absl::lts_20220623::FormatTime[abi:cxx11](std::basic_string_view<char, std::char_traits<char> >, absl::lts_20220623::Time, absl::lts_20220623::TimeZone)'
/nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39/bin/ld: google/cloud/libgoogle_cloud_cpp_common.so.2.4.0: undefined reference to `absl::lts_20220623::ParseTime(std::basic_string_view<char, std::char_traits<char> >, std::basic_string_view<char, std::char_traits<char> >, absl::lts_20220623::Time*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)'
/nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39/bin/ld: google/cloud/libgoogle_cloud_cpp_common.so.2.4.0: undefined reference to `absl::lts_20220623::strings_internal::CatPieces[abi:cxx11](std::initializer_list<std::basic_string_view<char, std::char_traits<char> > >)'
/nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39/bin/ld: google/cloud/libgoogle_cloud_cpp_common.so.2.4.0: undefined reference to `absl::lts_20220623::ByChar::Find(std::basic_string_view<char, std::char_traits<char> >, unsigned long) const'
collect2: error: ld returned 1 exit status
```
