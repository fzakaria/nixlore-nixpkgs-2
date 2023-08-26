From: "MartinLoeper" <MartinLoeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hack-font: not found by Gnome (or any other app probably)
Date: Sat, 26 Aug 2023 00:51:43 +0000
Message-ID: <234151.c1694088413@nixpkgs.nixlore.dev>
In-Reply-To: <234151@nixpkgs.nixlore.dev>
References: <234151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234151#issuecomment-1694088413
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it seems to work when adding: 
```
  fonts.packages = [
    pkgs.hack-font
  ];
```
