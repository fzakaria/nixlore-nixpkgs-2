From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: 7.0.0.1035 -> 13.3.1.22
Date: Wed, 25 Nov 2020 11:26:34 +0000
Message-ID: <104880.c733649125@nixpkgs.nixlore.dev>
In-Reply-To: <104880@nixpkgs.nixlore.dev>
References: <104880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104880#issuecomment-733649125
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now it runs fine:

```console
[nix-shell:~/.cache/nixpkgs-review/pr-104880-3]$ viber
qml: CALL_WEB_VIEW_DEBUG: callWebEngineLoader active: false
qrc:/QML/DebugMenu.qml:248: TypeError: Cannot call method 'isIdentityChangeNotificationsEnabled' of undefined
...
qrc:/QML/Feed/FeedView.qml:108:5: QML ListViewEx: Binding loop detected for property "bottomMargin"
^C
[nix-shell:~/.cache/nixpkgs-review/pr-104880-3]$
```
