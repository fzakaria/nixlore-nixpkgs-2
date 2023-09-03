From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Albert not running natively on wayland
Date: Sun, 03 Sep 2023 10:41:40 +0000
Message-ID: <246841.c1704147239@nixpkgs.nixlore.dev>
In-Reply-To: <246841@nixpkgs.nixlore.dev>
References: <246841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246841#issuecomment-1704147239
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error as you when I **do not** have `qt6.qtwayland` in the environment.
But albert works fine for me on wayland with Qt6 qtwayland available.
```
environment.systemPackages = with pkgs; [ qt6.qtwayland ];
programs.sway.extraPackages = with pkgs; [ albert ];
```
