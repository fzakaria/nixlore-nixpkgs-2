From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 24 Mar 2023 20:54:53 +0000
Message-ID: <220515.c1483395134@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#issuecomment-1483395134
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 220515` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
> Fails a test:
> 
> ```
> shavee-aarch64-linux> failures:
> shavee-aarch64-linux>     zfs::tests::dataset_does_not_exists_test
> ```
> 
> Might be related to `qemu` not having all the kernel modules in the build VM. Though then I would expect more ZFS related tests to fail…
> 
> Can someone build on native-native?

yes, I was able to build on native. Any recommendations? Should I skip that test? I'll rebase in some hours.
