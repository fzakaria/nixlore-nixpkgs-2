From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: added sound.hdaJackRetask option
Date: Wed, 12 May 2021 10:50:03 +0000
Message-ID: <122497.c839673820@nixpkgs.nixlore.dev>
In-Reply-To: <122497@nixpkgs.nixlore.dev>
References: <122497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122497#issuecomment-839673820
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying `alsa` module for a specific sound card seems excessive to me. I think this should be done at `modprobe` or `udev` level not as a `systemd` service.

Example: https://bbs.archlinux.org/viewtopic.php?id=259661.
