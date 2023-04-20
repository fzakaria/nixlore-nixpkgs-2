From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Thu, 20 Apr 2023 08:59:25 +0000
Message-ID: <226105.r1393535139@nixpkgs.nixlore.dev>
In-Reply-To: <226105@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#pullrequestreview-1393535139
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to start when running in Gnome:
```console
❯ arianna
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
QApplication: invalid style override 'adwaita' passed, ignoring it.
        Available styles: Windows, Fusion
QQmlApplicationEngine failed to load component
qrc:/content/ui/main.qml:31:22: Type LibraryPage unavailable
qrc:/content/ui/LibraryPage.qml:10:1: module "org.kde.quickcharts" is not installed
```
