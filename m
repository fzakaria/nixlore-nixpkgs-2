From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plexwebsocket: 0.0.12 -> 0.0.13, python3Packages.plexapi: 4.5.0 -> 4.5.1
Date: Thu, 08 Apr 2021 06:22:23 +0000
Message-ID: <118436.c815483530@nixpkgs.nixlore.dev>
In-Reply-To: <118436@nixpkgs.nixlore.dev>
References: <118436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118436#issuecomment-815483530
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `home-assistant-2021.3.4` I get:

```bash
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/nh0xq1n9drsgvzasrdhnxll8py9lp2r6-homeassistant-2021.3.4.drv' failed with exit code 1; last 10 log lines:
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/components/cast/test_home_assistant_cast.py::test_remove_entry[pyloop]
  FAILED tests/components/cast/test_init.py::test_creating_entry_sets_up_media_player[pyloop]
  FAILED tests/components/sonos/test_init.py::test_creating_entry_sets_up_media_player[pyloop]
  ERROR tests/components/cast/test_media_player.py
  ERROR tests/components/sonos/test_media_player.py
  ERROR tests/components/sonos/test_plex_playback.py
  = 3 failed, 7435 passed, 5 skipped, 425 warnings, 3 errors in 1221.69s (0:20:21) =
```

The updates are part of `2021.4.0`,  thus perhaps this version is needed for the tests to pass.
