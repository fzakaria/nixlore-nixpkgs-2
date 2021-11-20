From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: skip tests on all archs
Date: Sat, 20 Nov 2021 02:09:37 +0000
Message-ID: <146706.c974575604@nixpkgs.nixlore.dev>
In-Reply-To: <146706@nixpkgs.nixlore.dev>
References: <146706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146706#issuecomment-974575604
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still getting a lot of failures on macos 10.15:
> 
> ```
> builder for '/nix/store/rqz1bs1c21nv7srhgixgnaqrl5vqbbrr-python3.8-sanic-21.9.1.drv' failed with exit code 2; last 10 log lines:
>            - tests/test_server_events.py:48 test_single_listener[after_server_stop]
>            - tests/test_server_events.py:59 test_register_listener[after_server_start]
>            - tests/test_server_events.py:59 test_register_listener[before_server_stop]
>            - tests/test_server_events.py:59 test_register_listener[after_server_stop]
>            - tests/test_server_events.py:74 test_all_listeners
>            - tests/test_server_events.py:85 test_all_listeners_as_convenience
>            - tests/test_server_events.py:97 test_trigger_before_events_create_server
>            - tests/test_server_events.py:186 test_missing_startup_raises_exception
>          2 error
>         75 deselected
> ```

Failing for me too. I will just skip them...
