From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.3.18 -> 2.3.19
Date: Wed, 11 May 2022 00:49:23 +0000
Message-ID: <172306.c1123057200@nixpkgs.nixlore.dev>
In-Reply-To: <172306@nixpkgs.nixlore.dev>
References: <172306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172306#issuecomment-1123057200
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux (emulated) I get:

```
file_cache_switch_fd ................................................. : ok
test-file-cache.c:266: Assert failed: file_cache_set_size(cache, 1024) == -1
Panic: file test-common.c: line 211 (test_expect_error_string_n_times): assertion failed: (expected_errors == 0)
test-common.c:245: Assert failed: suppress == TRUE
```

building `dovecot`. But ofborg appears ok so :shrug:
