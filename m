From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.28.5 -> 3.28.7
Date: Thu, 01 Jun 2023 10:56:14 +0000
Message-ID: <235370.c1571823476@nixpkgs.nixlore.dev>
In-Reply-To: <235370@nixpkgs.nixlore.dev>
References: <235370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235370#issuecomment-1571823476
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested with QGIS test dataset:

```
$ nix-build -A qgis-ltr

$ ./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs
```
![screen-imincik-2023-06-01-12:51:49](https://github.com/NixOS/nixpkgs/assets/476346/6d320a68-9efb-4ed0-9f1b-ac84a10b873b)
