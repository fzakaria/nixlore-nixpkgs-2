From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.22.14 -> 3.22.15
Date: Mon, 30 Jan 2023 16:33:16 +0000
Message-ID: <213606.c1408948351@nixpkgs.nixlore.dev>
In-Reply-To: <213606@nixpkgs.nixlore.dev>
References: <213606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213606#issuecomment-1408948351
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested tested by:

* `nix-build -A qgis`
* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`

![screen-imincik-2023-01-30-17:33:43](https://user-images.githubusercontent.com/476346/215537776-07d9d12d-4968-49e6-98e9-8fbaada4611d.png)
