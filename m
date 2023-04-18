From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pahole: 1.24-unstable-2023-03-02 -> 1.25
Date: Tue, 18 Apr 2023 01:33:24 +0000
Message-ID: <226723.r1389143346@nixpkgs.nixlore.dev>
In-Reply-To: <226723@nixpkgs.nixlore.dev>
References: <226723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226723#pullrequestreview-1389143346
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

aarch64 failing on kfunc is a known issue ( https://github.com/iovisor/bpftrace/issues/2496 incorrectly lead me to believe it should work ; sorry I forgot about it I'll fix the test)

The BTF part passed on both linux archs, so all good for me. I'll submit a separate patch for the passthru tests if you don't.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
