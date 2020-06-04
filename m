From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus : Restarting the dbus service blocks for +5 seconds, waiting for a timeout on nscd
Date: Thu, 04 Jun 2020 07:31:55 +0000
Message-ID: <89123.c638661854@nixpkgs.nixlore.dev>
In-Reply-To: <89123@nixpkgs.nixlore.dev>
References: <89123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89123#issuecomment-638661854
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a few years old so I'm not sure it applies (although it seems like it does): https://wiki.ubuntu.com/DbusRestart

Basically this can be boiled down to "don't restart dbus".
