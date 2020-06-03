From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus : Restarting the dbus service blocks for +5 seconds, waiting for a timeout on nscd
Date: Wed, 03 Jun 2020 08:06:18 +0000
Message-ID: <89123.c638034096@nixpkgs.nixlore.dev>
In-Reply-To: <89123@nixpkgs.nixlore.dev>
References: <89123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89123#issuecomment-638034096
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system wide dbus instance should have no impact on your graphical session so restarting it should be completely safe. I just tried and it was fine.

Can you show the output of `systemd-cgls` to show what it has launched directly?
