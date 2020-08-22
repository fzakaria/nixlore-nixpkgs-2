From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs1770gain: 0.5.2 -> 0.7.0
Date: Sat, 22 Aug 2020 10:02:17 +0000
Message-ID: <90504.c678621555@nixpkgs.nixlore.dev>
In-Reply-To: <90504@nixpkgs.nixlore.dev>
References: <90504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90504#issuecomment-678621555
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review reports an error for beets:
```
failed with exit code 1
builder for '/nix/store/h7dardi7s50c7p4v0pqbd3bjvwr1f021-beets-1.4.9.drv' failed with exit code 1; last 10 log lines:
      six.reraise(exc_info[1], None, exc_info[2])
    File "/nix/store/0dgwycx10h6yikb94a2wl32bliglsfdm-python3.8-six-1.15.0/lib/python3.8/site-packages/six.py", line 700, in reraise
      value = tp()
  TypeError: 'UserError' object is not callable
  
  ----------------------------------------------------------------------
  Ran 1901 tests in 65.611s
  
  FAILED (SKIP=29, errors=3)
  builder for '/nix/store/h7dardi7s50c7p4v0pqbd3bjvwr1f021-beets-1.4.9.drv' failed with exit code 1
cannot build derivation '/nix/store/d5fgzljqyrjla0fc6gnblcv44093g174-env.drv': 1 dependencies couldn't be built
```
