From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailhog: 1.0.0 -> 1.0.1
Date: Wed, 09 Sep 2020 13:39:31 +0000
Message-ID: <97445.r485010678@nixpkgs.nixlore.dev>
In-Reply-To: <97445@nixpkgs.nixlore.dev>
References: <97445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97445#pullrequestreview-485010678
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Small change to Diff about fetcher rev, then LGTM.

I tried to run the test, but got the following error, not worth debugging IMHO. Would appreciate a merger to look over the test before merging, b/c I have no experience w/ nixos tests

```
error: a 'x86_64-linux' with features {kvm, nixos-test} is required to build '/nix/store/s52b23f87zr48j8h6srbiq5z09i17blk-vm-test-run-mailhog.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, nixos-test}
```
