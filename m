From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Tue, 22 Dec 2020 05:11:34 +0000
Message-ID: <103102.c749342289@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-749342289
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cawilliamson Did you eventually get WoW 9.0.2 running? Starting `Wow.exe` ends in an Access Violation popup for me.

https://gist.github.com/mweinelt/241d77476daf8efa2439731a398add82

This is on wine 5.22:

```
      (wineWowPackages.unstable.override {
        mingwSupport = true;
        vulkanSupport = true;
      })
```
