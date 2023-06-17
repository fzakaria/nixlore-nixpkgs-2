From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add cctv-viewer application
Date: Sat, 17 Jun 2023 16:44:14 +0000
Message-ID: <235013.r1484789786@nixpkgs.nixlore.dev>
In-Reply-To: <235013@nixpkgs.nixlore.dev>
References: <235013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235013#pullrequestreview-1484789786
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The application fails to start on NixOS x86_64:
```
$ cctv-viewer 
QQmlApplicationEngine failed to load component
qrc:/src/RootWindow.qml:5:1: plugin cannot be loaded for module "QtQuick.Controls": Cannot protect module QtQuick.Controls 2 as it was never registered
```

Also squash the commits to two commits and use the commit messages as documented in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md:
 - additios of you to the maintainers file
 - init of this application
