From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kitty:_0.18.1_=E2=86=92_0.18.2?=
Date: Thu, 30 Jul 2020 16:26:47 +0000
Message-ID: <94240.c666506513@nixpkgs.nixlore.dev>
In-Reply-To: <94240@nixpkgs.nixlore.dev>
References: <94240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94240#issuecomment-666506513
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 94240` on darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> - kitty
> 
> ```
> builder for '/nix/store/cc6c9qb5l1d4frav2cv80cjhv1ir3zrm-kitty-0.18.2.drv' failed with exit code 1; last 10 log lines:
>       cache[rtype].remove(name)
>   KeyError: '/mp-vkbse8fx'
>   Traceback (most recent call last):
>     File "/nix/store/rf859gichqk3rvxw7xnlavpc8zalsk62-python3-3.8.3/lib/python3.8/multiprocessing/resource_tracker.py", line 201, in main
>       cache[rtype].remove(name)
>   KeyError: '/mp-onh27hyr'
>   Traceback (most recent call last):
>     File "/nix/store/rf859gichqk3rvxw7xnlavpc8zalsk62-python3-3.8.3/lib/python3.8/multiprocessing/resource_tracker.py", line 201, in main
>       cache[rtype].remove(name)
>   KeyError: '/mp-bkf0meiz'
> cannot build derivation '/nix/store/51cgkdi3qv0j1127mwvxwjmxrp2bq82b-env.drv': 1 dependencies couldn't be built
> ```

Can you do a `nix log /nix/store/cc6c9qb5l1d4frav2cv80cjhv1ir3zrm-kitty-0.18.2.drv` ?
