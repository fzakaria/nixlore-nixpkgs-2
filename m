From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 0.7.3 -> 0.8.0
Date: Wed, 15 Jun 2022 09:35:50 +0000
Message-ID: <171527.c1156237965@nixpkgs.nixlore.dev>
In-Reply-To: <171527@nixpkgs.nixlore.dev>
References: <171527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171527#issuecomment-1156237965
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried to investigate, like I said on the issue above, sometimes the error that comes when opening Haruna is:
```
unknown() : QQmlApplicationEngine failed to load component

unknown() : qrc:/qml/main.qml:78:5: SettingsEditor is not a type
```
But `SettingsEditor` doesn't exist anymore: https://invent.kde.org/multimedia/haruna/-/commit/c7f0fa831e42e6d4b4692abde6e1634dc7f0a6f5.
Does anyone know what is going on?
Tried to do the workaround on https://github.com/NixOS/nixpkgs/issues/177720, didn't solve anything.
