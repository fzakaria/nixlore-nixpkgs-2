From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Mon, 05 Jun 2023 21:19:04 +0000
Message-ID: <226867.c1577492978@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1577492978
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing, could you retry using xcb as a platform after having installed in the environnement [`qt6.qtwayland`](https://search.nixos.org/packages?channel=23.05&show=qt6.qtwayland&from=0&size=50&sort=relevance&type=packages&query=qt6.qtwayland) and/or this [`libsForQt5.qt5.qtwayland`](https://search.nixos.org/packages?channel=23.05&show=libsForQt5.qt5.qtwayland&from=0&size=50&sort=relevance&type=packages&query=qt5.qtwayland) ?
EDIT : Also set `QT_QPA_PLATFORMTHEME=qt5ct` 

So to sum up run : 
> QT_QPA_PLATFORMTHEME=qt5ct QT_QPA_PLATFORM=xcb genymotion`
