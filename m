From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.28.3 -> 3.32.2
Date: Wed, 23 Aug 2023 14:59:39 +0000
Message-ID: <250717.c1690123984@nixpkgs.nixlore.dev>
In-Reply-To: <250717@nixpkgs.nixlore.dev>
References: <250717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250717#issuecomment-1690123984
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa ,

thank you very much for approval.

I was not sure setting variable like this is a good idea. What do you think ?

```
  preBuild = ''
    export QT_QPA_PLATFORM_PLUGIN_PATH=${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms
  '';
```
