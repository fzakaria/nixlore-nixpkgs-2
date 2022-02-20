From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome v2022.1.4 fails to compile esp32 firmware
Date: Sun, 20 Feb 2022 22:41:36 +0000
Message-ID: <161114.c1046336879@nixpkgs.nixlore.dev>
In-Reply-To: <161114@nixpkgs.nixlore.dev>
References: <161114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161114#issuecomment-1046336879
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mine says
```python
# Source https://github.com/letscontrolit/ESPEasy/pull/3845#issuecomment-1005864664

import esptool
from SCons.Script import ARGUMENTS

# pylint: disable=E0602
Import("env")  # noqa

```
is what esphome keeps generating even if i remove it
