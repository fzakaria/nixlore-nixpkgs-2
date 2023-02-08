From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teos: 0.1.2 -> 0.2.0
Date: Wed, 08 Feb 2023 22:59:30 +0000
Message-ID: <215182.c1423348992@nixpkgs.nixlore.dev>
In-Reply-To: <215182@nixpkgs.nixlore.dev>
References: <215182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215182#issuecomment-1423348992
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems these tests fail on Linux now (both aarch64-linux and x86_64-linux):

```
retrier::tests::test_manage_retry_misbehaving
retrier::tests::test_manage_retry_reachable
retrier::tests::test_manage_retry_rejected
retrier::tests::test_manage_retry_subscription_error
```
(see https://logs.nix.ci/?key=nixos/nixpkgs.215182&attempt_id=c01d808f-13bf-4ef7-8020-e27e798d45d8)

-----

This one fails on aarch64-linux:
```
retrier::tests::test_manage_retry_while_idle
```
(see https://logs.nix.ci/?key=nixos/nixpkgs.215182&attempt_id=cf9cab14-7ac9-4cc8-a256-5d68fdadd62b)
