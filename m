From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.28.2 -> 3.28.3
Date: Mon, 30 Jan 2023 09:26:16 +0000
Message-ID: <213529.c1408255496@nixpkgs.nixlore.dev>
In-Reply-To: <213529@nixpkgs.nixlore.dev>
References: <213529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213529#issuecomment-1408255496
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested tested by:

* `nix-build -A qgis`
* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`
![screen-imincik-2023-01-30-10:20:38](https://user-images.githubusercontent.com/476346/215438209-157e45d0-52ee-451e-a333-8db17e1d0f0b.png)
