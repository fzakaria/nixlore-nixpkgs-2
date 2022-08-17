From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Wed, 17 Aug 2022 13:33:42 +0000
Message-ID: <186692.c1218017417@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1218017417
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound doesn't seem to work, specifically with this PR.
```
Godot Engine v3.5.stable.custom_build - https://godotengine.org/
OpenGL ES 3.0 Renderer: Mesa Intel(R) HD Graphics 620 (KBL GT2)
Async. shader compilation: OFF
ALSA lib pcm.c:2655:(snd_pcm_open_conf) Either /nix/store/mdgpj79x2j8hmdlzpiby6g9dw631h7r4-alsa-plugins-1.2.7.1/lib/alsa-lib/libasound_module_pcm_pulse.so cannot be opened or _snd_pcm_pulse_open was not defined inside
ERROR: Condition "status < 0" is true. Returned: ERR_CANT_OPEN
   at: init_device (drivers/alsa/audio_driver_alsa.cpp:89)
WARNING: All audio drivers failed, falling back to the dummy driver.
     at: initialize (servers/audio_server.cpp:222)
```
