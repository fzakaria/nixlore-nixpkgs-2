From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.15 -> 3.22.16
Date: Tue, 07 Feb 2023 11:28:28 +0000
Message-ID: <215108.c1420622389@nixpkgs.nixlore.dev>
In-Reply-To: <215108@nixpkgs.nixlore.dev>
References: <215108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215108#issuecomment-1420622389
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested tested:

* `nix-build -A qgis-ltr`
* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`
![screen-imincik-2023-02-07-12:27:01](https://user-images.githubusercontent.com/476346/217232916-39fbf8d4-4d32-4d73-b7b4-98aed78cb2ed.png)
