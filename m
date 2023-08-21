From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.28.3 -> 3.30.1
Date: Mon, 21 Aug 2023 18:37:14 +0000
Message-ID: <224805.c1686839548@nixpkgs.nixlore.dev>
In-Reply-To: <224805@nixpkgs.nixlore.dev>
References: <224805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224805#issuecomment-1686839548
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build with 

```
  preBuild = ''
    export QT_QPA_PLATFORM_PLUGIN_PATH=${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms
  '';

```

With this setting, the build was successful ! /cc @timlinux
