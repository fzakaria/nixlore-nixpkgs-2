From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Fri, 09 Dec 2022 03:04:26 +0000
Message-ID: <198805.c1343781576@nixpkgs.nixlore.dev>
In-Reply-To: <198805@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#issuecomment-1343781576
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Undefined symbols for architecture x86_64:
  "testing::Matcher<std::__1::basic_string_view<char, std::__1::char_traits<char> > const&>::Matcher(char const*)", referenced from:
      testing::internal::ElementsAreMatcherImpl<std::__1::vector<std::__1::basic_string_view<char, std::__1::char_traits<char> >, std::__1::allocator<std::__1::basic_string_view<char, std::__1::char_traits<char> > > > const&>::ElementsAreMatcherImpl<std::__1::__wrap_iter<char const* const*> >(std::__1::__wrap_iter<char const* const*>, std::__1::__wrap_iter<char const* const*>) in array_test.cc.o
      testing::internal::ElementsAreMatcherImpl<std::__1::vector<std::__1::basic_string_view<char, std::__1::char_traits<char> >, std::__1::allocator<std::__1::basic_string_view<char, std::__1::char_traits<char> > > > const&>::ElementsAreMatcherImpl<std::__1::__wrap_iter<char const* const*> >(std::__1::__wrap_iter<char const* const*>, std::__1::__wrap_iter<char const* const*>) in array_binary_test.cc.o
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
