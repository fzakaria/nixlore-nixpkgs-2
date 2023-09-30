From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: 1.11.0 -> 1.11.1
Date: Sat, 30 Sep 2023 10:02:59 +0000
Message-ID: <258136.c1741730695@nixpkgs.nixlore.dev>
In-Reply-To: <258136@nixpkgs.nixlore.dev>
References: <258136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258136#issuecomment-1741730695
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258136` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- coredns
- coredns.man
- kuma
- kuma-experimental
```
       > --- FAIL: TestCorefile1 (0.00s)
       >     corefile_test.go:15: Expected an error got none
       > Not executing TestPrometheusImports: faillint not found
       > FAIL
       > FAIL       github.com/coredns/coredns/test 7.101s
       > FAIL
```
