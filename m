From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.16 -> 3.28.5
Date: Tue, 04 Apr 2023 14:06:22 +0000
Message-ID: <224648.c1496037708@nixpkgs.nixlore.dev>
In-Reply-To: <224648@nixpkgs.nixlore.dev>
References: <224648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224648#issuecomment-1496037708
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested manually:

* build `nix-build -A qgis-ltr`
* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`
![screen-imincik-2023-04-04-15:57:56](https://user-images.githubusercontent.com/476346/229818905-5f048a91-a364-4084-8ca1-e94ee2057e35.png)
