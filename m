From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Sun, 03 Jul 2022 14:19:28 +0000
Message-ID: <179701.c1173099583@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1173099583
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using HDMI-1 instead of HDMI-0 is also working for me.

The default Raspberry Pi OS doesn't need this workaround.

Some raspberry pi resources [0, 1] suggest setting `hdmi_force_hotplug = 1`. Perhaps that's worth a try?

[0] https://forums.raspberrypi.com/viewtopic.php?t=34061
[1] https://forums.raspberrypi.com/viewtopic.php?f=28&t=58151
