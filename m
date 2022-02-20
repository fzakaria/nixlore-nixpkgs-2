From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome v2022.1.4 fails to compile esp32 firmware
Date: Sun, 20 Feb 2022 22:41:23 +0000
Message-ID: <161114.c1046336846@nixpkgs.nixlore.dev>
In-Reply-To: <161114@nixpkgs.nixlore.dev>
References: <161114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161114#issuecomment-1046336846
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That file is dervied from https://github.com/esphome/esphome/blob/2022.1.4/esphome/components/esp8266/post_build.py.script, which looks the same for 2022.1.4. No esptool import in there.
