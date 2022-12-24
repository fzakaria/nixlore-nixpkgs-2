From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.advantage-air: 0.4.1 -> 0.4.2
Date: Sat, 24 Dec 2022 06:19:50 +0000
Message-ID: <206612.c1364470805@nixpkgs.nixlore.dev>
In-Reply-To: <206612@nixpkgs.nixlore.dev>
References: <206612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206612#issuecomment-1364470805
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure is
```
tests/components/advantage_air/test_light.py::test_light_async_setup_entry
       >   /build/source/tests/conftest.py:222: UserWarning: Lingering timer after test <TimerHandle when=6282.955719402931 async_track_point_in_utc_time.<locals>.run_action(<Job HassJobT...ffee65f2f80>>>) at /build/source/homeassistant/helpers/event.py:1305>
       >     warnings.warn(f"Lingering timer after test {handle}")
```
Not sure if it's just an issue on my machine or not
