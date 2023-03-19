From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: inherit from __splicedPackages to fix cross
Date: Sun, 19 Mar 2023 20:12:44 +0000
Message-ID: <220374.c1475384443@nixpkgs.nixlore.dev>
In-Reply-To: <220374@nixpkgs.nixlore.dev>
References: <220374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220374#issuecomment-1475384443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plasma5Packages is more or less just an alias for libsForQt5. 
```
  # plasma5Packages maps to the Qt5 packages set that is used to build the plasma5 desktop
  plasma5Packages = libsForQt5;
```
I don't get the warning right now anymore but I forgot which shenanigans I did to get it.
