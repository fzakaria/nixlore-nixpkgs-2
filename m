From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Python_dvc_=E2=80=98platformdirs=E2=80=99_has_no_attribute_?= =?utf-8?q?=E2=80=98site=5Fcache=5Fdir=E2=80=99?=
Date: Fri, 19 May 2023 16:42:36 +0000
Message-ID: <232790.c1554866926@nixpkgs.nixlore.dev>
In-Reply-To: <232790@nixpkgs.nixlore.dev>
References: <232790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232790#issuecomment-1554866926
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/platformdirs/platformdirs/blob/main/CHANGES.rst#platformdirs-310-2023-03-03
https://github.com/iterative/dvc/blob/main/pyproject.toml#L51
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/platformdirs/default.nix#L14

Looks like dvc is looking is using and older version platformdirs (3.0.0)
