From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] fscrypt-experimental: 0.3.0 -> 0.3.3
Date: Fri, 25 Feb 2022 00:22:53 +0000
Message-ID: <161733.r893147704@nixpkgs.nixlore.dev>
In-Reply-To: <161733@nixpkgs.nixlore.dev>
References: <161733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161733#pullrequestreview-893147704
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161733` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fscrypt-experimental

Basic binary runs on a VM:
```session
$ ./results/fscrypt-experimental/bin/fscrypt --version
fscrypt version v0.3.3

$ ./results/fscrypt-experimental/bin/fscrypt status
filesystems supporting encryption: 0
filesystems with fscrypt metadata: 0

MOUNTPOINT  DEVICE     FILESYSTEM  ENCRYPTION   FSCRYPT
/           /dev/sda1  ext4        not enabled  No
```
