From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.keepassxc: Add regression test for #163482
Date: Thu, 10 Mar 2022 21:12:24 +0000
Message-ID: <163608.c1064509166@nixpkgs.nixlore.dev>
In-Reply-To: <163608@nixpkgs.nixlore.dev>
References: <163608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163608#issuecomment-1064509166
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@underscore-j I tried to capture your instructions to reproduce the bug, but the test succeeds. See the changed test. You can run it with:

```
$ nix-build . -A nixosTests.keepassxc.driverInteractive
$ ./result/bin/nixos-test-driver --interactive
```
