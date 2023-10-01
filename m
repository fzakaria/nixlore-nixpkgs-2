From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 6.1.6 -> 6.1.11
Date: Sun, 01 Oct 2023 15:11:14 +0000
Message-ID: <258358.c1742111021@nixpkgs.nixlore.dev>
In-Reply-To: <258358@nixpkgs.nixlore.dev>
References: <258358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258358#issuecomment-1742111021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to now require `click`.

```
Processing esphome-208393 (board: esp8285; framework: arduino; platform: platformio/espressif8266@3.2.0)
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Library Manager: Installing esphome/ESPAsyncTCP-esphome @ 2.0.0
Unpacking  [####################################]  100%
Library Manager: ESPAsyncTCP-esphome@2.0.0 has been installed!
Library Manager: Installing esphome/ESPAsyncWebServer-esphome @ 3.1.0
Unpacking  [####################################]  100%
Library Manager: ESPAsyncWebServer-esphome@3.1.0 has been installed!
Library Manager: Resolving dependencies...
Library Manager: Installing ottowinter/ESPAsyncTCP-esphome
Unpacking  [####################################]  100%
Library Manager: ESPAsyncTCP-esphome@1.2.3 has been installed!
Library Manager: Installing bblanchon/ArduinoJson @ 6.18.5
Unpacking  [####################################]  100%
Library Manager: ArduinoJson@6.18.5 has been installed!
ModuleNotFoundError: No module named 'click':
  File "/nix/store/y1zhn538365gh9pp31fpw0lq2z51l0sz-platformio-6.1.11/lib/python3.10/site-packages/platformio/builder/main.py", line 20:
    import click
================================================================================ [FAILED] Took 1.72 seconds ================================================================================
```
