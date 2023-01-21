From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant complains of missing `bluetoothctl`
Date: Sat, 21 Jan 2023 10:14:40 +0000
Message-ID: <211879.c1399222326@nixpkgs.nixlore.dev>
In-Reply-To: <211879@nixpkgs.nixlore.dev>
References: <211879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211879#issuecomment-1399222326
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originates here: https://github.com/hbldh/bleak/blob/v0.19.5/bleak/backends/bluezdbus/version.py#L14

Do you have bluez enabled (`hardware.bluetooth.enable`) on the machine?
