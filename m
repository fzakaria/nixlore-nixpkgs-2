From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rink: 0.5.1 -> 0.6.0
Date: Sun, 11 Apr 2021 21:24:00 +0000
Message-ID: <119146.r633054944@nixpkgs.nixlore.dev>
In-Reply-To: <119146@nixpkgs.nixlore.dev>
References: <119146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119146#pullrequestreview-633054944
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119146#issuecomment-817374730)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119146]$ ./results/rink/bin/rink 

   0: Failed to load currency data
   1: Failed to fetch currency.json
   2: Failed to write to cache dir
   3: failed to persist temporary file: Invalid cross-device link (os error 18)
   4: Invalid cross-device link (os error 18)

Backtrace omitted.
Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
> 4*3
12  (dimensionless)
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
