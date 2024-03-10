From: "hannut" <hannut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 can't find rastertoufr2
Date: Sun, 10 Mar 2024 21:37:57 +0000
Message-ID: <174630.c1987370549@nixpkgs.nixlore.dev>
In-Reply-To: <174630@nixpkgs.nixlore.dev>
References: <174630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174630#issuecomment-1987370549
X-GitHub-Login: hannut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

canon-cups-ufr2 needs also the gutenprintBin driver. When both are installed it just works ™️ 

`  services.printing.drivers = [
    pkgs.gutenprintBin
    pkgs.canon-cups-ufr2
  ];
`
