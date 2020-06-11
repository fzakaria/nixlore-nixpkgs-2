From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: test failure
Date: Thu, 11 Jun 2020 17:43:40 +0000
Message-ID: <90149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hass # Connection to localhost 8123 port [tcp/*] succeeded!
(11.48 seconds)
hass: must succeed: curl --fail http://localhost:8123/lovelace
(0.07 seconds)
hass: must succeed: curl --fail -H 'x-ha-access: some_secret' http://localhost:8123/api/
hass # [   25.987891] hass[751]: 2020-06-11 14:06:25 WARNING (MainThread) [homeassistant.components.http.ban] Login attempt or request with invalid authentication from 127.0.0.1
hass # curl: (22) The requested URL returned error: 401 Unauthorized
hass: output: 
Test "Check that Home Assistant's web interface and API can be reached" failed with error: "command `curl --fail -H 'x-ha-access: some_secret' http://localhost:8123/api/` failed (exit code 22)"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90149
