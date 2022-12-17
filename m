From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.26.2 -> 3.28.2
Date: Sat, 17 Dec 2022 07:30:47 +0000
Message-ID: <206492.c1356088620@nixpkgs.nixlore.dev>
In-Reply-To: <206492@nixpkgs.nixlore.dev>
References: <206492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206492#issuecomment-1356088620
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR manually tested tested by:

* building by `export NIXPKGS_ALLOW_INSECURE=1; nix-build -A qgis`

* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`
![screen-imincik-2022-12-17-08:29:15](https://user-images.githubusercontent.com/476346/208231038-e0a5c755-0fa7-4a7d-adde-89f2fae0a483.png)
