From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd:_readd_dbus-org.freedesktop.login?= =?utf-8?q?1.service_to_upstreamS=E2=80=A6?=
Date: Mon, 22 Nov 2021 16:16:00 +0000
Message-ID: <146964.c975687169@nixpkgs.nixlore.dev>
In-Reply-To: <146964@nixpkgs.nixlore.dev>
References: <146964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146964#issuecomment-975687169
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw
```
systemctl list-unit-files | grep dbus
dbus-org.freedesktop.hostname1.service      alias           -
dbus-org.freedesktop.import1.service        alias           -
dbus-org.freedesktop.locale1.service        alias           -
dbus-org.freedesktop.login1.service         alias           -
dbus-org.freedesktop.machine1.service       alias           -
dbus-org.freedesktop.ModemManager1.service  alias           -
dbus-org.freedesktop.NetworkManager.service alias           -
dbus-org.freedesktop.nm-dispatcher.service  alias           -
dbus-org.freedesktop.timedate1.service      alias           -
dbus-org.freedesktop.timesync1.service      alias           -
```

systemctl lists dbus-org. services as aliases
