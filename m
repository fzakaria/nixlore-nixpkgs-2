From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: init at 1.2.2
Date: Thu, 01 Sep 2022 13:22:46 +0000
Message-ID: <163667.c1234276237@nixpkgs.nixlore.dev>
In-Reply-To: <163667@nixpkgs.nixlore.dev>
References: <163667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163667#issuecomment-1234276237
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  preConfigure = ''
    export HOME=$TMPDIR/home
    mkdir -p $HOME/.config/keepmenu
    cp config.ini.example $HOME/.config/keepmenu/config.ini
  '';
```

fixed `pythonImportsCheck` error
