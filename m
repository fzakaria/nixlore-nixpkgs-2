From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.26.2 -> 3.28.1
Date: Sat, 10 Dec 2022 15:31:50 +0000
Message-ID: <205339.c1345288607@nixpkgs.nixlore.dev>
In-Reply-To: <205339@nixpkgs.nixlore.dev>
References: <205339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205339#issuecomment-1345288607
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR manually tested tested by: 
* building by `export NIXPKGS_ALLOW_INSECURE=1;  nix-build -A qgis`

* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`

![screen-imincik-2022-12-10-16:28:27](https://user-images.githubusercontent.com/476346/206862747-67560988-2458-40df-8a0e-877ea626bb52.png)
