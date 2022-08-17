From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5: fix build for aarch64-darwin
Date: Wed, 17 Aug 2022 06:42:22 +0000
Message-ID: <186612.rc947508282@nixpkgs.nixlore.dev>
In-Reply-To: <186612.rc947194134@nixpkgs.nixlore.dev>
References: <186612@nixpkgs.nixlore.dev> <186612.rc947194134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186612#discussion_r947508282
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/pyqt5-pyproject-darwin-min-sdk.patch b/pkgs/development/python-modules/pyqt/pyqt5-pyproject-darwin-min-sdk.patch
> @@ -0,0 +1,8 @@
> +diff --git a/pyproject.toml b/pyproject.toml
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -16,4 +16,5 @@
> +
> + [tool.sip.project]
> + verbose = true

Yes, I know, you think `postPatch` will be better for this case?
