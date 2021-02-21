From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Sun, 21 Feb 2021 17:28:43 +0000
Message-ID: <113222.c782893304@nixpkgs.nixlore.dev>
In-Reply-To: <113222@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#issuecomment-782893304
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't actually run deadd-notification-center via systemd, so I usually just test the package by running the binary. 
But when I tried with systemctl I get a different error:
```
Unable to init server: Could not connect: Connection refused
cannot open display: :0
```
I'm not super proficient with systemd service files, so I don't yet know the fix to that.

For you it looks like the daemon started then error-ed out.
