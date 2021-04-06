From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plexwebsocket: 0.0.12 -> 0.0.13, python3Packages.plexapi: 4.5.0 -> 4.5.1
Date: Tue, 06 Apr 2021 23:55:41 +0000
Message-ID: <118436.c814506100@nixpkgs.nixlore.dev>
In-Reply-To: <118436@nixpkgs.nixlore.dev>
References: <118436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118436#issuecomment-814506100
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failures:
> 
> ```shell
> warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
> builder for '/nix/store/r0rwax3ag7n93vml5zqpv9xk9rvnprsi-homeassistant-2021.3.4.drv' failed with exit code 1; last 10 log lines:
>   tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
>     /nix/store/5470xw15wnn972ap0c4f7q642z4nvh6f-python3-3.8.8/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
>       warnings.warn(
>   
>   -- Docs: https://docs.pytest.org/en/stable/warnings.html
>   =========================== short test summary info ============================
>   FAILED tests/components/sonos/test_init.py::test_creating_entry_sets_up_media_player[pyloop]
>   ERROR tests/components/sonos/test_media_player.py
>   ERROR tests/components/sonos/test_plex_playback.py
> ```

Scroll way up, this only a very slim summary of what is actually going wrong. The actual test failure is far more interesting.
