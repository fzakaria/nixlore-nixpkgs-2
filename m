From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add opencl
Date: Wed, 22 Jun 2022 07:35:49 +0000
Message-ID: <177438.c1162755168@nixpkgs.nixlore.dev>
In-Reply-To: <177438@nixpkgs.nixlore.dev>
References: <177438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177438#issuecomment-1162755168
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have issues with olive-editor.
```
       > /nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: /nix/store/7mpy6n7n0ga4d5kyqlk5ib62c5dgw78c-zimg-3.0.4/lib/libzimg.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_release()@CXXABI_1.3.13'
       > /nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: /nix/store/7mpy6n7n0ga4d5kyqlk5ib62c5dgw78c-zimg-3.0.4/lib/libzimg.so.2: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::reserve()@GLIBCXX_3.4.29'
       > /nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: /nix/store/l5q1lsxisz0hj6g2lz90baqf71vjm27y-ffmpeg-full-4.4.1/lib/libavfilter.so: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
       > /nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: /nix/store/7mpy6n7n0ga4d5kyqlk5ib62c5dgw78c-zimg-3.0.4/lib/libzimg.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_addref()@CXXABI_1.3.13'
       > collect2: error: ld returned 1 exit status
       > make: *** [Makefile:851: olive-editor] Error 1
```
Is `olive-editor` working on 22.05?
