From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 12:40:16 +0000
Message-ID: <105439.c770827341@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770827341
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you can bring the changes into this PR or give me a link to another branch / PR I can try test on my machine.

I was merely thinking of something as simple as running `clang++ -c foo.cc` on darwin:
```cpp
namespace test {
  extern thread_local int foo;
}
```
Does that compile with clang 7? Does it fail with clang 6?
