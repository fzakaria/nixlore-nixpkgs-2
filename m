From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Mon, 24 Jan 2022 21:17:42 +0000
Message-ID: <148344.c1020555770@nixpkgs.nixlore.dev>
In-Reply-To: <148344@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#issuecomment-1020555770
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, disregard that, looks like a problem with the plasma 5.24 beta:
```console
xdp-kde-screencast: Start called with parameters:
xdp-kde-screencast:     handle:  "/org/freedesktop/portal/desktop/request/1_59/obs6"
xdp-kde-screencast:     session_handle:  "/org/freedesktop/portal/desktop/session/1_59/obs2"
xdp-kde-screencast:     app_id:  ""
xdp-kde-screencast:     parent_window:  ""
xdp-kde-screencast:     options:  QMap()
QQmlApplicationEngine failed to load component qrc:/ScreenChooserDialog.qml:13:1: Type PWD.SystemDialog unavailable file:///nix/store/bfs2vvwnlxmarqwgwxp42vnpam8glp3w-plasma-workspace-5.23.90/lib/qt-5.15.3/qml/org/kde/plasma/workspace/dialogs/SystemDialog.qml:132:9: MobileSystemDialog is not a type
QObject::connect: Cannot connect (nullptr)::accept() to ScreenChooserDialog::accept()
QObject::connect: Cannot connect (nullptr)::reject() to ScreenChooserDialog::reject()
QObject::connect: Cannot connect (nullptr)::clearSelection() to ScreenChooserDialog::clearSelection()
Failed to load dialog, cannot exec
```
