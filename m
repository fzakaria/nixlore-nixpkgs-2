From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python 3.10 - anyio 3.6.2
Date: Mon, 12 Jun 2023 17:23:57 +0000
Message-ID: <237398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237398
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `netbox` from amd64 for an arm64 host

### Build log

```
test_run_in_custom_limiter[asyncio]
...
test_run_in_custom_limiter[asyncio+uvloop]
tests/test_to_thread.py:82: in test_run_in_custom_limiter
    assert num_active_threads == 3
E   assert 2 == 3
```

### Additional context

error: builder for '/nix/store/2b0xf4i0nrcfzcqr4js4zjybblj9sb95-python3.10-hpack-4.0.0.drv' failed with exit code 1
error: builder for '/nix/store/mfmlrsh0rihsfmxhclc7ifgdaihygi0k-python3.10-s3transfer-0.6.0.drv' failed with exit code 1;

Should I report these separately or in this thread?

### Notify maintainers

I'm not sure who to tag for Python packages

### Metadata

```
• Updated input 'nixos':
    'github:nixos/nixpkgs/85bcb95aa83be667e562e781e9d186c57a07d757' (2023-06-09)
  → 'github:nixos/nixpkgs/d3bb401dcfc5a46ce51cdfb5762e70cc75d082d2' (2023-06-10)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237398
