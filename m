From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.28.3 -> 3.32.2
Date: Wed, 23 Aug 2023 10:55:03 +0000
Message-ID: <250717.c1689747294@nixpkgs.nixlore.dev>
In-Reply-To: <250717@nixpkgs.nixlore.dev>
References: <250717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250717#issuecomment-1689747294
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested:

* running built binary with test project from QGIS source code
```
nix-build -A qgis
./result/bin/qgis
```

![screen-imincik-2023-08-23-12:55:32](https://github.com/NixOS/nixpkgs/assets/476346/f7ec83f2-9ba9-4b8f-9efa-4427102628fe)


* Python console
![screen-imincik-2023-08-23-13:54:26](https://github.com/NixOS/nixpkgs/assets/476346/bf3370ed-8063-42c9-abc0-abd74d559412)
