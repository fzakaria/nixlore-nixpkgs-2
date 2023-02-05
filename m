From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Sun, 05 Feb 2023 20:30:25 +0000
Message-ID: <213619.c1418257510@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#issuecomment-1418257510
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an other way to get the running version of plasmashell. Maybe this one would work in all situations?
```
⏚ [:~] % qdbus org.kde.plasmashell /MainApplication org.qtproject.Qt.QCoreApplication.applicationVersion
5.26.4
```
