From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 12:26:52 +0000
Message-ID: <252348.c1715628182@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1715628182
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it would be sensible to update the list of modules anyway?
> 
> ```
>       boot.initrd.availableKernelModules = [
>         "bcachefs"
>         "sha256" "chacha20" "poly1305" # encrypted devices
>         "crc32c" "crc64" "xxhash" # checksums
>         "lz4" "lz4hc" "zstd" # compression
>         "raid6_pq" "xor" # erasure coding
>         "mean_and_variance"
>       ];
> ```

I honestly don't see why not. I'll add it in a future commit.
