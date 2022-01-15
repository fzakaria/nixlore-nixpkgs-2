From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] strace: 5.15 -> 5.16
Date: Sat, 15 Jan 2022 11:14:26 +0000
Message-ID: <154609.r853539141@nixpkgs.nixlore.dev>
In-Reply-To: <154609@nixpkgs.nixlore.dev>
References: <154609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154609#pullrequestreview-853539141
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 154609` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- timedoctor

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  1 package failed to build:

- gcl_2_6_13_pre

  3 packages built:

- libabigail
- strace
- tests.trivial-builders.references

---

gcl build failure predates this bump

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
