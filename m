From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.libtmux: 0.22.1 -> 0.23.0post0
Date: Thu, 31 Aug 2023 01:07:20 +0000
Message-ID: <251205.c1700151989@nixpkgs.nixlore.dev>
In-Reply-To: <251205@nixpkgs.nixlore.dev>
References: <251205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251205#issuecomment-1700151989
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251205` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- arsenal
- arsenal.dist
- python310Packages.libtmux
- python310Packages.libtmux.dist
- python311Packages.libtmux
- python311Packages.libtmux.dist
- tmuxp
- tmuxp.dist

Error Log
```
___________________________ test_function_times_out ____________________________

    def test_function_times_out() -> None:
        ini = time()

        def never_true() -> bool:
            return False

        with pytest.raises(WaitTimeout):
            retry_until(never_true, 1)

        end = time()

>       assert abs((end - ini) - 1.0) < 0.01
E       assert 0.029343605041503906 < 0.01
E        +  where 0.029343605041503906 = abs(((1693444149.9940178 - 1693444148.9646742) - 1.0))

tests/test_test.py:41: AssertionError
```
This looks like a problem with my pc.
