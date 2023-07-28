From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Fri, 28 Jul 2023 22:55:29 +0000
Message-ID: <238100.c1656417721@nixpkgs.nixlore.dev>
In-Reply-To: <238100@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#issuecomment-1656417721
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also rewrote `print-hashes` to not have duplicates

I don't know what this means? With `print-hashes.sh` I get the same as you have for `1.21rc3`?

> and also added a 121 bootstrap.

> This means I have Go cross-compiling working for my riscv64 targets, which is nice, since they have published bootstrap binary builds for riscv64.

Will deal with stuff like this in a follow up, primary concern with this PR is aarch64/x86_64 on darwin/linux.
