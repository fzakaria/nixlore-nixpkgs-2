From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] sourcehut: update-6
Date: Tue, 08 Sep 2020 20:49:20 +0000
Message-ID: <91324.c689128462@nixpkgs.nixlore.dev>
In-Reply-To: <91324@nixpkgs.nixlore.dev>
References: <91324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91324#issuecomment-689128462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into fixing these on master:
```
https://github.com/NixOS/nixpkgs/pull/91324
22 packages failed to build:
cinnamon.cinnamon-common cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver mirage-im python37Packages.cairosvg python37Packages.cssselect2 python37Packages.pygal python37Packages.qasm2image python37Packages.svglib python37Packages.tinycss2 python37Packages.weasyprint python37Packages.xml2rfc python38Packages.cairosvg python38Packages.cssselect2 python38Packages.pygal python38Packages.qasm2image python38Packages.svglib python38Packages.tinycss2 python38Packages.weasyprint xml2rfc sourcehut.gitsrht sourcehut.metasrht

11 packages built:
python37Packages.mistletoe python38Packages.mistletoe sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.hgsrht sourcehut.hubsrht sourcehut.listssrht sourcehut.mansrht sourcehut.pastesrht sourcehut.python sourcehut.todosrht
```
