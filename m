From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 2021.1.2 -> 2021.1.3
Date: Sat, 16 Jan 2021 01:00:39 +0000
Message-ID: <109463.c761279468@nixpkgs.nixlore.dev>
In-Reply-To: <109463@nixpkgs.nixlore.dev>
References: <109463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109463#issuecomment-761279468
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 109463` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- home-assistant

Unfortunately, I am not able to test the application:
```
./hass
2021-01-15 19:01:30 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Setup failed for cloud: Unable to import component: No module named 'hass_nabucasa'
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Setup failed for zeroconf: Unable to import component: No module named 'zeroconf'
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Setup failed for tts: Unable to import component: No module named 'mutagen'
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Setup failed for ssdp: Unable to import component: No module named 'netdisco'
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Setup failed for mobile_app: Unable to import component: No module named 'hass_nabucasa'
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of default_config. Setup failed for dependencies: cloud, mobile_app, ssdp, zeroconf
2021-01-15 19:01:31 ERROR (MainThread) [homeassistant.setup] Setup failed for default_config: Could not set up all dependencies.
```
