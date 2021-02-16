From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Tue, 16 Feb 2021 15:23:54 +0000
Message-ID: <113222.c779908624@nixpkgs.nixlore.dev>
In-Reply-To: <113222@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#issuecomment-779908624
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got
```
   services.dbus.packages = [
      pkgs.deadd-notification-center
    ];

  systemd.packages = [
    pkgs.deadd-notification-center
  ];
```
yet `systemctl list-units` doesn't list deadd ?
As for the dbus part as I am using home-manager so I am not sure if deadd  is supposed to work in the first place, I probably would need to tweak things a bit.
