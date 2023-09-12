From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 07:15:13 +0000
Message-ID: <252348.c1715134978@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1715134978
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it would be sensible to update the list of modules anyway?

```
      boot.initrd.availableKernelModules = [
        "bcachefs"
        "sha256" "chacha20" "poly1305" # encrypted devices
        "crc32c" "crc64" "xxhash" # checksums
        "lz4" "lz4hc" "zstd" # compression
        "raid6_pq" "xor" # erasure coding
        "mean_and_variance"
      ];
```
