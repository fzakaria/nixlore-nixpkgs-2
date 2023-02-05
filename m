From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVINO fails to build with linker error (`undefined reference ...@CXXABI_1.3.13`)
Date: Sun, 05 Feb 2023 18:55:28 +0000
Message-ID: <182999.c1418234589@nixpkgs.nixlore.dev>
In-Reply-To: <182999@nixpkgs.nixlore.dev>
References: <182999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182999#issuecomment-1418234589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/0gzd0049bywqhzi5anbydsxil7r1lfrj-binutils-2.38/bin/ld: /nix/store/dk31cwsfaqggdkj0bgd42n3mvbwsbixl-tbb-2020.3/lib/libtbb.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_addref()@CXXABI_1.3.13'

The original error meant that tbb was built with gcc 11, while openvino was built using gcc 10.
