From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 applications broken on darwin
Date: Tue, 09 Aug 2022 03:31:37 +0000
Message-ID: <185615.c1208870668@nixpkgs.nixlore.dev>
In-Reply-To: <185615@nixpkgs.nixlore.dev>
References: <185615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185615#issuecomment-1208870668
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bamboo Tracker:

- Qt 5.12 Good
- Qt 5.14 Failed to launch
- Qt 5.15 Good

Wireshark

- Qt 5.12 Good with warning `The plugin usbdump.so has no plugin_version symbol`
- Qt 5.14 Failed to launch
- Qt 5.15 Good with warning `The plugin usbdump.so has no plugin_version symbol`

By the way, when I was building Wireshark, `lrelease` might crash if sandbox is enabled, see https://github.com/NixOS/nixpkgs/pull/82815.
