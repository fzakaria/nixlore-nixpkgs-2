From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepdiff: fixup after incorrect update
Date: Thu, 19 May 2022 08:29:07 +0000
Message-ID: <173575.c1131397953@nixpkgs.nixlore.dev>
In-Reply-To: <173575@nixpkgs.nixlore.dev>
References: <173575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173575#issuecomment-1131397953
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, thanks a lot for tracking it down.

The failure of `ttp` should be fixed.

```bash
error: builder for '/nix/store/k73xqbh60vpvrjvpprxgd89rr87kq4dq-python3.9-ttp-0.8.4.drv' failed with exit code 1;
[...]
       > FAILED test/pytest/test_misc.py::test_in_threads_parsing - assert False
       > ===== 1 failed, 221 passed, 2 skipped, 21 deselected, 1 warning in 54.36s ======
```
