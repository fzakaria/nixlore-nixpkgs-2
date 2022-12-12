From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.10 -> 3.22.13
Date: Mon, 12 Dec 2022 16:56:23 +0000
Message-ID: <205575.c1346875284@nixpkgs.nixlore.dev>
In-Reply-To: <205575@nixpkgs.nixlore.dev>
References: <205575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205575#issuecomment-1346875284
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @willcohen .

Manually tested by:
* building with `export NIXPKGS_ALLOW_INSECURE=1;  nix-build -A qgis-ltr`
* running built qgis binary with QGIS test project
```
./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs
``` 

![screen-imincik-2022-12-12-17:55:44](https://user-images.githubusercontent.com/476346/207106130-bc8311bc-77a1-45c2-bed4-96f6d8c19668.png)
