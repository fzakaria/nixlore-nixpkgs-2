From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include-what-you-use` fails to find standard headers
Date: Mon, 19 Sep 2022 15:44:05 +0000
Message-ID: <189753.c1251200266@nixpkgs.nixlore.dev>
In-Reply-To: <189753@nixpkgs.nixlore.dev>
References: <189753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189753#issuecomment-1251200266
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have c++ working I will PR upstream to see what they think about the patch.

On Arch `include-what-you-use $CXXFLAGS file.cc` works fine. With my patch we need to add `-x c++` and it works fine after. When compiling `g++` is equal to `gcc -x c++` and same for clang. So I though to introduce `include-what-you-use++`. Another thing I could try is to locate where it detect the file is cpp file so I could patch here.

@trofi an idea on this ?
