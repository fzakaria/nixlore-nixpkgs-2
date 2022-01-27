From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: 10.8.0 -> 10.8.1
Date: Thu, 27 Jan 2022 21:11:18 +0000
Message-ID: <157000.r865432663@nixpkgs.nixlore.dev>
In-Reply-To: <157000@nixpkgs.nixlore.dev>
References: <157000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157000#pullrequestreview-865432663
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 157000` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- phoronix-test-suite

`phoronix-test-suite system-info` does what's intended.

Darwin failures might be regressions. But the install tests failing to grep the version is a weird failure.
The correct version is reported on Linux platform.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
