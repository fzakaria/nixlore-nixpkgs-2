From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] gdm / gnome-shell hang on startup
Date: Tue, 21 Dec 2021 18:26:33 +0000
Message-ID: <150985.c999000087@nixpkgs.nixlore.dev>
In-Reply-To: <150985@nixpkgs.nixlore.dev>
References: <150985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150985#issuecomment-999000087
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, on real hardware but on staging-next ( `nixpkgs   staging-next +  nixos-rebuild -I nixpkgs="$PWD" build`)
```
 ~/D/O/nixpkgs   staging-next +  git log                                                              Tue 21 Dec 2021 12:26:57 PM CST
commit 4dc4893c659ee60fa7ccaa760d480fa5422eff60 (HEAD -> staging-next)
Author: Austin Butler <austinabutler@gmail.com>
Date:   Mon Dec 20 00:59:40 2021 -0800

    digikam: 7.3.0 -> 7.4.0

commit 8e905650c85fea989a267da5fed9e48d74065103
Author: Fabián Heredia Montiel <fabianhjr@protonmail.com>
Date:   Thu Dec 16 10:05:28 2021 -0600

    Revert "gnome.mutter: 41.1 -> 41.2"
    
    This reverts commit 7fd3e067cd2929e1c0b59287b5b799ad7450f59d.

commit 0649635b59dda810a1ba705ce72f305a42233414 (origin/staging-next)
Author: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
Date:   Tue Dec 21 13:20:47 2021 -0500

    exiv2: fix for darwin sandbox
```
