From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 20 Apr 2022 02:06:33 +0000
Message-ID: <169296.c1103375890@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1103375890
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still having some trouble building qml applications.
Found this nice piece of TODO in cmake files from qtdeclarative
```
    # Find location of qml dir.
    # TODO: qt.prf implies that there might be more than one qml import path to
    #       pass to qmlimportscanner.
    set(qml_path "${QT6_INSTALL_PREFIX}/${QT6_INSTALL_QML}")
```
Luckily there is only this one single reference to QT6_INSTALL_PREFIX and can be easily fixed.
